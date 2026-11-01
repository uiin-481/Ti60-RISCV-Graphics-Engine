"""验证 Windows 发布链路覆盖当前转换器、资源、字库与离线方向图集。"""
from pathlib import Path
import ast,re,unittest
ROOT=Path(__file__).resolve().parents[1]
class PublishAssetContract(unittest.TestCase):
 def test_current_native_assets_and_publish_pipeline(self):
    script=(ROOT/'publish_starport.ps1').read_text(encoding='utf-8-sig')
    tree=ast.parse((ROOT/'tools/build_attack_fx_header.py').read_text(encoding='utf-8'))
    sheets=next(ast.literal_eval(n.value) for n in tree.body if isinstance(n,ast.Assign) and any(isinstance(t,ast.Name) and t.id=='SHEETS' for t in n.targets))
    def group(name):
        block=re.search(r'\$'+name+r'\s*=\s*@\((.*?)\)',script,re.S)
        self.assertIsNotNone(block,name)
        return set(re.findall(r"'([^']+)'",block.group(1)))
    expected={f'assets/attack_fx/{name}.png' for name,_,_,_ in sheets}
    fx=group('fxFiles');gushu=group('gushuFiles');r4=group('r4Files')
    self.assertEqual({x for x in fx if x.endswith('.png')},expected)
    newshots={f'assets/attack_fx/{name}.png' for name in ('bolt','bolt_pierce','bolt_blast','divine_feather')}
    self.assertTrue(newshots<=gushu)
    disk={f'assets/attack_fx/{p.name}' for p in (ROOT/'assets/attack_fx').glob('*.png')}
    self.assertEqual(disk,expected|newshots)
    manifest={line.split('  ',1)[1] for line in (ROOT/'tools/rgb565_assets.sha256').read_text().splitlines() if re.match(r'^[0-9a-f]{64}  ',line)}
    self.assertEqual(group('assetInputs'),manifest)
    self.assertTrue((gushu|r4|fx)<=manifest)
    for rel in manifest:self.assertTrue((ROOT/rel).is_file(),rel)
    for converter in ('build_gushu_runtime_assets.py','build_huishi_r4_runtime.py','build_player_animations_header.py','build_attack_fx_header.py','build_enemy_sprites_header.py','build_stealth_header.py','build_armored_mech_header.py','build_ui_header.py','build_title_assets_header.py','rgb565_sprites.py'):
        self.assertTrue((ROOT/'tools'/converter).is_file(),converter)
        self.assertIn(converter,script)
    self.assertIn("Convert-AssetGroup '更新古蜀方向弹、标题与中文界面'",script)
    self.assertNotIn("Convert-AssetGroup '更新 AEGIS",script)
    self.assertNotIn('tools\\build_boss_bullets_header.py',script)
    self.assertIn('Sort-Object -Unique',script)
    self.assertIn('sp_assets_load(', (ROOT/'platform/pc/win32_main.c').read_text(encoding='utf-8'))
if __name__=='__main__':unittest.main(verbosity=2)
