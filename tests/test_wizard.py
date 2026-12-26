"""Check the DCL that is actually embedded in the APPLOAD bundle."""
from pathlib import Path
import sys, re, json
sys.dont_write_bytecode = True
root = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(root))
from build import ac, dialogs, forms

src = (ac/'CDP.lsp').read_text(encoding='utf-8-sig')
list(forms(src))
lines = [json.loads(line) for line in src.split("(defun cdp:dcl-lines",1)[0].splitlines() if line.startswith('"') and line.endswith('"')]
dcl = '\n'.join(lines)
assert dcl.splitlines() == dialogs((ac/'CDP.dcl').read_text(encoding='utf8')).splitlines()
pages = re.findall(r'^(cdp_\w+) : dialog \{(.*?)^\}', dcl, re.S|re.M)
dialogs_by_name = dict(pages)
assert len(pages) == len(dialogs_by_name)
for name, body in pages:
    assert body.count('{') == body.count('}'), name
    keys = re.findall(r'\bkey\s*=\s*"([^"]+)"', body)
    assert len(set(keys)) == len(keys), name
    assert body.count("is_cancel=true") + body.count("ok_cancel;") == 1, name
    assert body.count("is_default=true") <= 1, name
for m, key, caption in [(0,'showlines','显示连线'), (1,'hidelines','隐藏连线')]:
    for i, iso, label in [(0,'isolate','孤立设备'),(1,'restore','恢复显示')]:
        body = dialogs_by_name[f'cdp_review{m}{i}']
        assert f'key="{key}";label="{caption}"' in body
        assert f'key="{iso}";label="{label}"' in body
        keys = set(re.findall(r': button \{key="(.*?)"',body))
        assert keys == {key, iso, 'issues','ignoreall','info','find','toexport','back','save','more','cancel'}
assert '扫描当前工作副本' in dialogs_by_name['cdp_resume']
assert '恢复当前' in dialogs_by_name['cdp_omitted']
assert '生成 Max 用设备 DWG' in dialogs_by_name['cdp_export']
assert 'key="outpath"' in dialogs_by_name['cdp_finish']
assert 'key="calibrate"' in dialogs_by_name['cdp_types']
for key in ['refcount','pickref','viewref','resetref']:
    assert f'key="{key}"' in dialogs_by_name['cdp_export']
assert 'key="references"' in dialogs_by_name['cdp_finish']
worker = (ac/'worker.lsp').read_text(encoding='utf8')
assert '(cdp:bind (cons h (cdr b)) row nil (nth 4 x) "FINAL")' in worker
assert worker.index('(foreach rec rows (cdp:wrap rec))') < worker.index('(if cdp:refs (cdp:ref-block ')
assert 'key="outline"' in dialogs_by_name['cdp_export']
assert '(action_tile "outline"' in src and '(cdp:change-hatch)' in src
assert 'KEEP_HATCH|1' in src and 'HATCHGENERATEBOUNDARY' in worker
assert '(not cdp:keep-hatch)' in worker and '_.-BLOCK' in worker
assert '(cdp:accept-refs ss mode)' in src
assert 'CDP_REFERENCE' in worker and 'cdp:ref-inspect' in worker
assert '清理工作副本' not in dcl
assert '1.1.1' in dialogs_by_name['cdp_export']
assert '(set_tile "marks"' not in src
src = '\n'.join(line for line in src.splitlines() if not line.startswith('"'))
assert '(defun cdp:extract-approved ' not in src
assert '(defun cdp:wrap ' not in src
assert '(defun cdp:erase-in-snapshot ' not in src
assert '(foreach record relock' in (ac/'worker.lsp').read_text(encoding='utf8')
assert '(getfiled "生成 Max 用设备 DWG / 选择保存位置" (cdp:max-default) "dwg" 1)' in src
assert '(cdp:normal-path' in src
assert '(cdp:check-response (cdp:read-utf receipt) (length (car plan)))' in src
assert '(vl-file-rename part done)' in (ac/'worker.lsp').read_text(encoding='utf8')
assert '导出设备数量与预览不符。' not in src
calls = set(re.findall(r'\((cdp:[\w-]+)(?=[\s)])',src.lower()))
defs = re.findall(r'\(defun\s+(cdp:[\w-]+)',src.lower())
assert not calls.difference(defs), calls.difference(defs)
assert len(set(defs)) == len(defs)
print(len(pages), 'dialogs, 4 review states and',len(defs),'CDP functions OK')
