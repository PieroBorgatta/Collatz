"""Package only this session's authored notes; verify every ZIP member."""
from pathlib import Path
import argparse, hashlib, json, shutil, subprocess, zipfile, datetime
parser=argparse.ArgumentParser()
parser.add_argument('--output-dir',required=True)
parser.add_argument('--pdf',required=True)
args=parser.parse_args()
repo=Path(__file__).resolve().parents[3]
notes=repo/'notes/post_v7_research_2026-11-17'
out=Path(args.output_dir).resolve(); pdf=Path(args.pdf).resolve()
if not pdf.is_file(): raise FileNotFoundError(pdf)
sha=lambda data: hashlib.sha256(data).hexdigest()
protocol=json.loads((notes/'protocol.json').read_text())
for path,digest in protocol['frozen_files'].items():
    if sha((repo/path).read_bytes())!=digest: raise RuntimeError('Frozen mismatch: '+path)
for file in notes.rglob('*.json'): json.loads(file.read_text())
allowed={'.md','.json','.lean','.py','.log','.tex'}
files=[f for f in sorted(notes.rglob('*')) if f.is_file() and f.suffix in allowed and '__pycache__' not in f.parts]
if not files:raise RuntimeError('No authored files')
out.mkdir(parents=True,exist_ok=True)
pdfout=out/'Collatz_post_v7_research_note_EN.pdf'
mdout=out/'Collatz_post_v7_synthesis_EN.md'
shutil.copyfile(pdf,pdfout);shutil.copyfile(notes/'RESEARCH_SYNTHESIS_EN.md',mdout)
entries={str(f.relative_to(repo)):f.read_bytes() for f in files}
entries[pdfout.name]=pdfout.read_bytes()
manifest={'scope':'Authored post-v7 notes and final PDF only; no external fulltexts, caches or compiled objects.','members':{name:sha(data) for name,data in entries.items()}}
archive=out/'Collatz_post_v7_session_materials.zip'
with zipfile.ZipFile(archive,'w',compression=zipfile.ZIP_DEFLATED,compresslevel=9) as z:
    for name,data in entries.items():z.writestr(name,data)
    z.writestr('DELIVERY_MANIFEST.json',json.dumps(manifest,indent=2)+'\n')
with zipfile.ZipFile(archive) as z:
    if z.testzip() is not None:raise RuntimeError('CRC failure')
    loaded=json.loads(z.read('DELIVERY_MANIFEST.json'))
    for name,digest in loaded['members'].items():
        if sha(z.read(name))!=digest:raise RuntimeError('Archive mismatch: '+name)
    if set(z.namelist())!=set(loaded['members'])|{'DELIVERY_MANIFEST.json'}:raise RuntimeError('Unexpected ZIP member')
commit=subprocess.check_output(['git','rev-parse','HEAD'],cwd=repo,text=True).strip()
state=json.loads((notes/'RESUME_STATE.json').read_text())
receipt={'created_at_utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'source_commit':commit,'branch':protocol['branch'],'session_state':state['goal_status'],'start_utc':protocol['start_utc'],'requested_deadline_utc':protocol['deadline_utc'],'completed_at_utc':state.get('completed_at_utc'),'actual_elapsed_seconds':state.get('actual_elapsed_seconds'),'authored_note_files':len(files),'archive_members_including_manifest':len(entries)+1,'crc_and_all_member_sha256':'passed','frozen_hashes_checked':len(protocol['frozen_files']),'outputs':{f.name:{'sha256':sha(f.read_bytes()),'bytes':f.stat().st_size} for f in [pdfout,mdout,archive]}}
(out/'DELIVERY_RECEIPT.json').write_text(json.dumps(receipt,indent=2)+'\n')
(out/'SHA256SUMS').write_text(''.join(v['sha256']+'  '+name+'\n' for name,v in receipt['outputs'].items()))
print(json.dumps(receipt,indent=2))
