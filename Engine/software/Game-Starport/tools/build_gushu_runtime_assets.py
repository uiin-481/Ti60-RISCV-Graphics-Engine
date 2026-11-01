#!/usr/bin/env python3
"""制作板端古蜀资源：方向预绘、原生标题、固定文案和宽屏铜框。"""
from pathlib import Path
import argparse
import json
import re
import shutil
from PIL import Image, ImageDraw, ImageFont
from rgb565_sprites import c_array, read_sprite, atomic_write_ascii

ROOT=Path(__file__).resolve().parents[1]
REPO=ROOT.parents[2]
SOURCE=REPO/'GuShu_V55_Full_Project_and_Tasks/starport'
SAMPLE=REPO/'Engine/results/2026-10-31/gushu_migration/samples'


def header(name,symbol,image):
    path=ROOT/'assets'/name
    path.parent.mkdir(parents=True,exist_ok=True)
    image.save(path,optimize=True)
    data=read_sprite(path,image.size)
    out=ROOT/'platform/pc'/f'{symbol}.h'
    atomic_write_ascii(out,'#pragma once\n#include <stdint.h>\n'+c_array('sp_'+symbol,data)+'\n')


def import_sources():
    paths=[*(f'enemies/{n}.png' for n in ('chaser_walk','sprinter_walk','stealth_walk','stealth_states','stealth_cloak_in','stealth_cloak_out')),
           'ui/hud_v35_bronze_frame.png','ui/hud_v43_talismans.png','ui/upgrade_relic_atlas.png']
    for rel in paths:
        dst=ROOT/'assets'/rel;dst.parent.mkdir(parents=True,exist_ok=True)
        shutil.copy2(SOURCE/'assets'/rel,dst)
    for n in ('bolt','bolt_pierce','bolt_blast','divine_feather'):
        dst=ROOT/'assets/source/v55_projectiles'/f'{n}.png';dst.parent.mkdir(parents=True,exist_ok=True)
        shutil.copy2(SOURCE/'assets/attack_fx'/f'{n}.png',dst)
    shutil.copy2(SOURCE/'assets/attack_fx/drone.png',ROOT/'assets/attack_fx/drone.png')
    for n in ('title_widescreen_concept','boss_bullets_concept'):
        shutil.copy2(SAMPLE/f'{n}.png',ROOT/'assets/source'/f'{n}.png')
    shutil.copy2(SOURCE/'assets/ui/zh_pixel_glyphs.png',ROOT/'assets/source/zh_pixel_glyphs.png')
    shutil.copy2(SOURCE/'include/sp/zh_glyph_codes.h',ROOT/'include/sp/zh_glyph_codes.h')
    for n in ('mist','arcs','body','glow'):
        name=f'huishi_{n}_{192 if n in ("mist","arcs") else 128 if n=="body" else 64}_60f.png'
        dest=ROOT/'assets/boss/huishi_r4/approved'/name;dest.parent.mkdir(parents=True,exist_ok=True)
        shutil.copy2(SOURCE/'assets/boss/huishi_r4/approved'/name,dest)


def direction_atlas(name,base,cell):
    source=Image.open(ROOT/'assets/source/v55_projectiles'/f'{name}.png').convert('RGBA')
    side=source.height//4
    output=Image.new('RGBA',(cell*6,cell*8))
    for frame in range(6):
        art=source.crop((frame*side,0,(frame+1)*side,side)).resize((base,base),Image.Resampling.NEAREST)
        # 玩家阵营降低亮度，轮廓和动画均来自 V55 原图。
        art.putdata([(int(r*.82),int(g*.82),int(b*.82),255 if a>=128 else 0) for r,g,b,a in art.getdata()])
        for direction in range(8):
            rotated=art.rotate(-45*direction,Image.Resampling.NEAREST,expand=True)
            output.alpha_composite(rotated,(frame*cell+(cell-rotated.width)//2,direction*cell+(cell-rotated.height)//2))
    header('attack_fx/'+name+'.png','gushu_'+name,output)


def bullets():
    header('boss/boss_bullets.png','gushu_bullets',
           Image.open(ROOT/'assets/boss/jade_v56/projectiles_baked.png').convert('RGBA'))
    for rel,name in (('boss/jade_v56/boss_ui.png','gushu_boss_ui'),
                     ('ui/v56_menus/panel.png','gushu_session_panel'),
                     ('ui/v56_menus/dim.png','gushu_session_dim')):
        header(rel,name,Image.open(ROOT/'assets'/rel).convert('RGBA'))


def text_resources(*,labels_only=False):
    # 固定文案直接合成一块色键图；运行时不逐字发命令。
    def function(text,name):
        match=re.search(r'(?m)^[a-zA-Z_][^\n]*\b'+name+r'\([^;{}]*?\)\s*\n\{',text)
        end=text.index('\n}',match.end())+2
        return match.start(),end,text[match.start():end]
    text=(ROOT/'src/view/game_view.c').read_text(encoding='utf-8-sig')
    requests=set();secondary=set()
    for name,scale in (('sp_upgrade_label',2),('sp_upgrade_hint_top',1),('sp_upgrade_hint_bottom',1),('sp_upgrade_route_label',1)):
        for phrase in re.findall(r'"([^"\n]*)"',function(text,name)[2]):
            if any(ord(ch)>127 for ch in phrase):
                requests.add((phrase,scale))
                if "hint" in name:secondary.add(phrase)
    # 所有运行时中文都预烘焙；代码中的固定文案不允许漏字变成问号。
    for phrase in re.findall(r'"([^"\n]*)"',text):
        if any(ord(ch)>127 for ch in phrase):requests.add((phrase,1))
    for phrase in ('生命','经验','分数'):requests.add((phrase,1))
    for phrase in ('开始探险','选择升级','游戏暂停','胜利','失败','重新开始','晦蚀核心','第一阶段','第二阶段','第三阶段','左右选择','确认升级','弩矢','神鸟','冲击波','冲刺','穿刺','爆裂','移动','分数'):
        requests.add((phrase,2))
    for phrase in ("游戏暂停","探索失败","遗迹重光"):
        requests.add((phrase,3))
    for phrase in ("正常模式","演示模式"):
        requests.add((phrase,2))
    def render(value,scale):
        # 原生 12px 点阵；大标题恰好放大两倍，保持同一像素网格。
        font=ImageFont.truetype(str(ROOT/'assets/source/fonts/fusion-pixel-12px-proportional-zh_hans.ttf'),12)
        width=max(1,round(font.getlength(value)))
        mask=Image.new('1',(width,12));draw=ImageDraw.Draw(mask)
        box=draw.textbbox((0,0),value,font=font)
        draw.text((0,(12-(box[3]-box[1]))//2-box[1]),value,font=font,fill=1)
        color=(192,188,161) if value in secondary else (213,179,106) if value in ('通用','穿刺','爆裂','灵场') else (151,215,174) if value=='准备' else (247,231,194)
        canvas=Image.new('RGBA',(width,12),color+(0,));canvas.putalpha(mask.convert('L'))
        if scale>1:canvas=canvas.resize((width*scale,12*scale),Image.Resampling.NEAREST)
        return canvas
    records=[];images=[]
    for phrase,scale in sorted(requests):
        images.append((phrase,scale,render(phrase,scale)))
    x=y=row=0;positions=[]
    for phrase,scale,art in images:
        if art.width>1024:continue
        if x+art.width>1024:x=0;y+=row;row=0
        positions.append((phrase,scale,x,y,art));x+=art.width;row=max(row,art.height)
    if y+row>288:raise ValueError('固定文案超出 288px 字库预算')
    atlas=Image.new('RGBA',(1024,288))
    lines=['#pragma once','#include <stdint.h>',
           'typedef struct sp_gushu_label { const char *text; uint16_t x,y,w,h; uint8_t scale; } sp_gushu_label;',
           'static const sp_gushu_label sp_gushu_labels[] = {']
    for phrase,scale,x,y,art in positions:
        atlas.alpha_composite(art,(x,y))
        lines.append('{'+json.dumps(phrase,ensure_ascii=False)+f',{x},{y},{art.width},{art.height},{scale}'+'},')
    lines+=['};','#define SP_GUSHU_LABEL_COUNT (sizeof(sp_gushu_labels)/sizeof(sp_gushu_labels[0]))']
    (ROOT/'include/sp/gushu_labels.h').write_text('\n'.join(lines)+'\n',encoding='utf-8',newline='\n')
    header('ui/gushu_labels.png','gushu_labels',atlas)
    if labels_only:return
    # 铜框端点保持原尺寸，中段离线平铺，运行时只复制一次。
    frame=Image.open(ROOT/'assets/ui/hud_v35_bronze_frame.png').convert('RGBA')
    hud=Image.new('RGBA',(960,64),(3,29,27,255))
    for x in range(0,960,64):
        hud.alpha_composite(frame.crop((224,0,288,16)),(x,0))
        hud.alpha_composite(frame.crop((224,16,288,28)),(x,52))
    hud.alpha_composite(frame.crop((0,32,109,96)),(0,0))
    hud.alpha_composite(frame.crop((526,0,640,64)),(846,0))
    for label,x,y in (('生命',118,14),('经验',118,39),('分数',402,14),('TIME',402,39),('SPRITES',570,14)):
        hud.alpha_composite(render(label,1),(x,y))
    pen=ImageDraw.Draw(hud)
    pen.rectangle((65,43,103,61),fill=(213,179,106,255))
    pen.rectangle((66,44,102,60),fill=(4,16,18,255))
    header('ui/gushu_hud_960.png','gushu_hud',hud)


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--import-v55',action='store_true')
    args=parser.parse_args()
    if args.import_v55:import_sources()
    for name,base,cell in (('bolt',16,24),('bolt_pierce',24,36),('bolt_blast',24,36),('divine_feather',16,24)):
        direction_atlas(name,base,cell)
    bullets()
    title=Image.open(ROOT/'assets/source/title_widescreen_concept.png').convert('RGBA').resize((960,540),Image.Resampling.NEAREST)
    header('title/starport_title_bg.png','gushu_title',title)
    text_resources()
    # 模型原图只读保存；构建时按两个独立面板裁切、量化、排入运行图集。
    generated=Image.open(ROOT/'assets/source/upgrade_frames_generated.png').convert('RGBA')
    mask=generated.getchannel('A').point(lambda v:255 if v>=128 else 0)
    atlas=Image.new('RGBA',(512,624))
    for i in range(2):
        left=i*(generated.width//2);right=(i+1)*(generated.width//2) if i==0 else generated.width
        box=mask.crop((left,0,right,generated.height)).getbbox()
        if not box:raise ValueError('卡面缺少独立的透明边界')
        art=generated.crop((left+box[0],box[1],left+box[2],box[3])).resize((224,304),Image.Resampling.NEAREST)
        art.putalpha(art.getchannel('A').point(lambda v:255 if v>=128 else 0))
        atlas.alpha_composite(art,(i*224,0))
    original=Image.open(ROOT/'assets/ui/upgrade_relic_atlas.png').convert('RGBA')
    icons=original.crop((312,0,504,240)).resize((256,320),Image.Resampling.NEAREST)
    atlas.alpha_composite(icons,(0,304))
    header('ui/gushu_upgrade_atlas.png','gushu_upgrades',atlas)
    header('ui/gushu_talismans.png','gushu_talismans',Image.open(ROOT/'assets/ui/hud_v43_talismans.png').convert('RGBA'))
    print('GuShu native assets generated')


if __name__=='__main__':main()
