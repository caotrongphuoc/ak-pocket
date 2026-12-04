// =====================================================================
//  AK POCKET v7 - Vo in 3D cho AK Embedded Base Kit STM32L151 (board v3 / REV 2.3)
//
//  So lieu tu repo the-ak-foundation/ak-base-kit-stm32l151:
//   - Gerber/drill : board 60x60x1.6, lo D3.2 (schematic: "3.2 mm non-plated mounting hole for M3 screw")
//   - Silkscreen   : OLED ER-OLED015-2 tai (30.0, 35.17), vung active 35.05x17.51 tam (30.0, 37.13)
//   - Pick & place : mat tren chi co S1..S4, 4 LED, OLED (+ Grove THT) -> khung man hinh rong duoc
//                    mat duoi: vung x19..38 / y48.7..60 trong -> dat mach tang ap
//   - Schematic    : J9 (mat duoi, header cai 2.0mm 2x5): chan 9 = GND, chan 10 = +5V
//   - TS-1102S     : nut cao 7.0 tu mat PCB, than 6x6x3.5
//
//  v7: mat truoc phang (kinh trong 1mm phang mat + khung den ben duoi), vo mong nhat,
//      mu phim in thap, 2 x AAA sat day, cong tac cung hong trai voi slogan.
//  Toa do: goc (0,0) = goc duoi-trai board nhin tu mat tren, mm.
// =====================================================================
PART      = "assembly";
GROVE     = true;    // true: kit co han 3 cong Grove (anh san pham) | false: khong co -> vo mong hon 1.8mm
KEEP_CAPS = false;   // true: giu mu phim den co san (lo D11.3) - phim se loi cao
SCHEME  = "classic";
SLOGAN1 = "Together we advance";
SLOGAN2 = "embedded system";
SIGNATURE = "PhuocCT2";
SIG_SVG   = "";
SIG_FONT  = "Kaushan Script";
SIG_W     = 44;
SIG_DEPTH = 0.5;
$fn = 56;
use <KaushanScript-Regular.ttf>   // tai font Kaushan Script (OFL) tu Google Fonts, dat canh file .scad

// ------------------------------------------------ kit
pcb_t = 1.6;  sw_top = 7.0;  sw_body = 3.5;  oled_t = 1.45;  oled_tape = 0.20;  grove_h = 6.0;
key_d  = 10.5;  key_top  = 13.0;   // mu phim den co san
rkey_d = 6.5;   rkey_top = 12.0;

// ------------------------------------------------ vo
wall = 1.8;  floor_t = 1.6;  panel_t = 1.6;  gap = 0.3;  tol = 0.2;  lip_h = 1.4;  edge_r = 1.2;
bottom_clear = 5.3;                               // J6/J9 cao 4.3 + 1.0
top_clear    = GROVE ? grove_h + 0.3 : 4.5;       // khong Grove: than nut 3.5 + vanh mu 0.7 + 0.3
// hoc pin 2 x AAA (IEC LR03: D10.5, dai 44.5)
aaa_d = 10.5;  aaa_len = 44.5;
bat_in_len = 49.0;                    // + la tiep diem phang + lo xo nen
bat_y0 = 2.0;  bat_h = 2*aaa_d + 0.6;  bat_y1 = bat_y0 + bat_h;
div_t = 1.6;
chin  = bat_y1 + div_t + 0.4;         // = 25.6
r_bl = 4;  r_br = 5;  r_tr = 4;  r_tl = 4;

W  = 60 + 2*(gap+wall);
H  = chin + 60 + gap + wall;
ox = gap + wall;  oy = chin;
z_pcb_bot = floor_t + bottom_clear;
z_split   = z_pcb_bot + pcb_t;
z_in_top  = z_split + top_clear;
T         = z_in_top + panel_t;
act_top   = z_split + sw_top;
bx0 = W/2 - bat_in_len/2;  bx1 = bx0 + bat_in_len;
cellA_y = bat_y0 + 0.15 + aaa_d/2;  cellB_y = bat_y1 - 0.15 - aaa_d/2;
bd_pt = 0.8;                          // nap pin nam phang trong ranh sau 0.8
cell_z = bd_pt + aaa_d/2;             // pin nam tren nap pin

function B(p) = [p[0]+ox, p[1]+oy];
module at(p, z=0) translate([p[0]+ox, p[1]+oy, z]) children();

// ------------------------------------------------ du lieu board
holes = [[3,3],[57,3],[3,57],[57,57]];
btns  = [[17.0,9.508],[30.0,9.508],[43.0,9.508]];
rst   = [4.888,48.176];
leds  = [[10.62,58.71],[15.70,58.71],[44.30,58.64],[49.32,58.64]];
oled_c = [30.0, 35.165];  oled_sz = [42.04, 27.22];
glass  = [oled_c[0]-oled_sz[0]/2, oled_c[0]+oled_sz[0]/2, oled_c[1]-oled_sz[1]/2, oled_c[1]+oled_sz[1]/2];
act    = [30.0-35.05/2, 30.0+35.05/2, 37.125-17.51/2, 37.125+17.51/2];
grove_c = [23.5, 33.98, 46.2];
qwiic_r = [44.93, 32.708, 22.48];
qwiic_l = [21.871, 32.708];
usb_y   = 11.275;
buzz    = [14.056, 54.047];
j9_c    = [17.0, 4.5];
boost   = [20.0, 48.7, 16.0, 11.4, 4.0];   // mach tang ap duoi PCB: x,y,dx,dy (toa do board), cao max

// ------------------------------------------------ hinh dang ngoai
module profile(o=0) {
    rs = [r_bl, r_br, r_tr, r_tl];
    hull() for (i=[0:3]) {
        cx = (i==0||i==3) ? rs[i] : W-rs[i];
        cy = (i<2) ? rs[i] : H-rs[i];
        translate([cx,cy]) circle(r=max(rs[i]+o,0.01), $fn=72);
    }
}
module body_outer() {
    n = 5;
    hull() for (i=[0:n]) {
        a = 90*i/n; dz = edge_r*(1-cos(a)); o = edge_r*(1-sin(a));
        translate([0,0,dz]) linear_extrude(0.01) profile(-o);
        translate([0,0,T-dz-0.01]) linear_extrude(0.01) profile(-o);
    }
}
module inner2d() profile(-wall);
module rrect2(r4, rad) {   // [x0,x1,y0,y1] toa do board
    translate([ox+r4[0], oy+r4[2]]) offset(r=rad) offset(delta=-rad) square([r4[1]-r4[0], r4[3]-r4[2]]);
}
function grow(r, g) = [r[0]-g, r[1]+g, r[2]-g, r[3]+g];

// ------------------------------------------------ cong (sau nap hong)
usb_zc = z_pcb_bot - 1.63;
module rrect_yz(w,h,r,d) { rotate([0,90,0]) linear_extrude(d,center=true)
    offset(r=r) square([h-2*r, w-2*r], center=true); }
module port_cuts() {
    translate([W-wall/2, oy+usb_y, usb_zc]) rrect_yz(12.4, 6.7, 3.2, wall*2+0.2);
    for (y=qwiic_r) translate([W-wall/2, oy+y, z_pcb_bot-2.0]) rrect_yz(7.6, 4.0, 0.8, wall*2+0.2);
    for (y=qwiic_l) translate([  wall/2, oy+y, z_pcb_bot-2.0]) rrect_yz(7.6, 4.0, 0.8, wall*2+0.2);
    if (GROVE) translate([W-wall/2, oy+(grove_c[0]+grove_c[2])/2, z_split+(grove_h+0.2)/2-0.01])
        rrect_yz(grove_c[2]-grove_c[0]+10.6, grove_h+0.2, 0.8, wall*2+0.2);
}

// ------------------------------------------------ nap hong truot (giong nap pin)
door_R = [ 1, oy+4.4,  oy+52.0, usb_zc-3.35-0.05, GROVE ? z_split+grove_h+0.25 : usb_zc+3.35+0.1];
door_L = [-1, oy+17.4, oy+37.2, z_pcb_bot-4.2, z_pcb_bot+1.0];
sd_m  = 1.3;
sd_z0 = 1.3;  sd_z1 = T-1.2;
sd_pt = 1.0;
sg_in = 0.5;  sg_out = 0.5;  sg_x0 = 1.0;  sg_x1 = 1.6;
sd_det = 3.0;
module side_place(s) { if (s>0) translate([W,0,0]) mirror([1,0,0]) children(); else children(); }
module side_door_cut(d) {
    s=d[0]; y0=d[1]; y1=d[2]; z0=d[3]; z1=d[4];
    ya = y0 - sd_m;
    side_place(s) {
        translate([-1, ya, sd_z0]) cube([1+sd_pt, H-ya+2, sd_z1-sd_z0]);
        for (zz=[[sd_z0-sg_out, sd_z0+sg_in], [sd_z1-sg_in, sd_z1+sg_out]])
            translate([sg_x0-0.01, ya, zz[0]]) cube([sg_x1-sg_x0+0.01, H-ya+2, zz[1]-zz[0]]);
        for (zz=[sd_z0-sg_out/2, sd_z1+sg_out/2]) translate([sg_x1, ya+sd_det, zz]) sphere(r=0.5, $fn=20);
        translate([-1, y0, z0]) cube([1+wall+0.05, y1-y0, z1-z0]);
    }
}
module side_door_shape(d) {
    s=d[0]; y0=d[1]; y1=d[2]; z0=d[3]; z1=d[4];
    ya = y0 - sd_m;  c = 0.15;  zc = (sd_z0+sd_z1)/2;
    difference() {
        union() {
            translate([0, ya+c, sd_z0+c]) cube([sd_pt-0.05, H-ya+1, sd_z1-sd_z0-2*c]);
            for (e=[0,1]) {
                zg0 = e==0 ? sd_z0-sg_out+c : sd_z1-sg_in;
                translate([sg_x0+0.05, ya+c, zg0]) cube([(sg_x1-0.1)-(sg_x0+0.05), H-ya+1, sg_out+sg_in-c]);
                translate([sd_pt-0.1, ya+c, e==0 ? sd_z0+c : sd_z1-sg_in]) cube([0.3, H-ya+1, sg_in-c]);
                intersection() {
                    translate([sg_x1-0.35, ya+sd_det, e==0 ? sd_z0-sg_out/2 : sd_z1+sg_out/2]) scale([1,1,0.5]) sphere(r=0.45, $fn=20);
                    translate([sg_x0+0.05, ya, 0]) cube([2, 20, T]);
                }
            }
        }
        if (s>0) translate([sd_pt-0.45, ya-1, usb_zc-2.2]) cube([1, H, 4.4]);   // ne vo USB-C
        for (i=[0:3]) translate([-1, H-7.5+i*1.5, zc-4]) cube([1.4, 0.7, 8]);   // ranh bam o dau tren
        if (s>0) translate([-0.01, (ya+H-8.5)/2, zc]) rotate([90,0,90]) linear_extrude(0.45)
            text(GROVE ? "USB-C  QWIIC  GROVE" : "USB-C   QWIIC", size=2.4, halign="center", valign="center",
                 font="Liberation Sans:style=Bold");
        else for (ln=[[SLOGAN1, zc+1.9], [SLOGAN2, zc-1.9]])          // slogan tren nap hong trai
            translate([-0.01, (ya+H-8.5)/2, ln[1]]) rotate([90,0,90]) mirror([1,0,0]) linear_extrude(0.45)
                text(ln[0], size=2.25, halign="center", valign="center", font="Liberation Sans:style=Bold");
    }
}
module side_door_placed(d) intersection() { side_place(d[0]) side_door_shape(d); body_outer(); }
module side_door_print(d) {
    rotate([0,-90,0]) translate([d[0]>0 ? -W : 0, -(d[1]-sd_m), 0]) {
        if (d[0]>0) translate([W,0,0]) mirror([1,0,0]) side_door_placed(d);
        else side_door_placed(d);
    }
}

// ------------------------------------------------ nap pin truot 
bd_x0 = bx0 - 0.25;  bd_x1 = bx1 + 0.25;
bd_y1 = bat_y1 + 1.0;
g_in = 0.8;  g_out = 0.8;  g_z0 = 0.8;  g_z1 = 1.25;
bo_x0 = bx0 + 1.05;  bo_x1 = bx1 - 1.05;
det_y = 3.0;
module bat_door_cut() {
    translate([bd_x0, -2, -1]) cube([bd_x1-bd_x0, bd_y1+2, 1+bd_pt]);
    for (sx=[0,1]) {
        xg0 = sx==0 ? bd_x0-g_out : bd_x1-g_in;
        translate([xg0, -2, g_z0-0.01]) cube([g_out+g_in, bd_y1+2, g_z1-g_z0+0.01]);
        translate([sx==0 ? bd_x0-g_out/2 : bd_x1+g_out/2, det_y, g_z1]) sphere(r=0.45, $fn=20);
    }
    translate([bo_x0, bat_y0, -1]) cube([bo_x1-bo_x0, bat_y1-bat_y0, floor_t+2]);
}
module bat_door() {
    c = 0.15;
    intersection() {
        difference() {
            union() {
                translate([bd_x0+c, -1, 0]) cube([bd_x1-bd_x0-2*c, bd_y1-c+1, bd_pt-0.05]);
                for (sx=[0,1]) {
                    xg0 = sx==0 ? bd_x0-g_out+c : bd_x1-g_in;
                    translate([xg0, -1, g_z0+0.03]) cube([g_out+g_in-c, bd_y1-c+1, (g_z1-0.08)-(g_z0+0.03)]);
                    translate([sx==0 ? bd_x0+c : bd_x1-g_in, -1, bd_pt-0.1]) cube([g_in-c, bd_y1-c+1, 0.2]);
                    intersection() {
                        translate([sx==0 ? bd_x0-g_out/2+c/2 : bd_x1+g_out/2-c/2, det_y, g_z1-0.32]) sphere(r=0.4, $fn=20);
                        translate([-10, -10, g_z0+0.03]) cube([W+20, 50, 5]); }
                }
            }
            for (i=[0:3]) translate([W/2-12, 1.6+i*1.4, -1]) cube([24, 0.65, 1.35]);
            translate([W/2, 17.0, -0.01]) mirror([1,0,0]) linear_extrude(0.4)
                text("2 x AAA  1.5V", size=3.0, halign="center", valign="center", font="Liberation Sans:style=Bold");
            translate([W/2, 11.5, -0.01]) mirror([1,0,0]) linear_extrude(0.4)
                text("SLIDE", size=2.2, halign="center", valign="center", font="Liberation Sans:style=Bold");
            for (sx=[-1,1]) translate([W/2+sx*8.5, 11.5, -0.01]) linear_extrude(0.4) polygon([[-1.4,1.2],[1.4,1.2],[0,-1.2]]);
        }
        body_outer();
    }
}

// ------------------------------------------------ lo moc khoa (L trong goc duoi-phai)
lj = [W-3.5, 3.5, z_split-1.9];  l_d = 2.2;
module lanyard_block() intersection() {
    translate([0,0,floor_t-0.01]) linear_extrude(z_split-floor_t+0.02) inner2d();
    translate([bx1+0.6, -1, 0]) cube([W, 7.5+1, T]);
}
module lanyard_cut() {
    translate(lj) { sphere(d=l_d+0.4, $fn=32);
        rotate([0,90,0]) cylinder(d=l_d, h=10, $fn=32);
        rotate([90,0,0]) cylinder(d=l_d, h=10, $fn=32); }
}

// ------------------------------------------------ hop pin + vach ngan (thuoc nap sau)
blk_top = z_in_top - 0.3;  div_top = z_in_top - 0.2;
wg = [3.0, 5.6];                       // ranh luon day trong khoi trai (x)
module battery_box() union() {
    intersection() { battery_box_raw(); translate([0,0,-1]) linear_extrude(z_split+1) profile(-wall+0.01); }
    intersection() { battery_box_raw(); translate([0,0,z_split-0.01]) linear_extrude(T) profile(-wall-0.25); }
}
module battery_box_raw() {
    difference() {
        union() {
            translate([2.0, wall, floor_t-0.01]) cube([bx0-2.0, bat_y1-wall, blk_top-floor_t]);         // khoi trai
            translate([bx1, wall, floor_t-0.01]) cube([W-2.0-bx1, bat_y1-wall, blk_top-floor_t]);       // khoi phai
            translate([2.0, bat_y1, floor_t-0.01]) cube([W-4.0, div_t, div_top-floor_t]);               // vach ngan
        }
        // trai: 2 la rieng (cuc ra +/-), phai: 1 la doi (noi A- voi B+)
        for (cy=[cellA_y, cellB_y]) translate([bx0-0.55, cy-4.75, 1.2]) cube([0.56, 9.5, 20]);
        translate([bx1-0.01, bat_y0+1.0, 1.2]) cube([0.56, bat_h-2.0, 20]);
        // ranh day ho phia tren + khe tai han -> qua vach ngan -> duoi PCB
        translate([wg[0], cellA_y-3, 2.0]) cube([wg[1]-wg[0], bat_y1-cellA_y+div_t+4, 20]);
        for (cy=[cellA_y, cellB_y]) translate([wg[1]-0.01, cy-1.0, 4.0]) cube([bx0-0.55-wg[1]+0.02, 2.0, 20]);
    }
}

// ------------------------------------------------ cong tac SS12D00G3 nam ngang duoi mep trai PCB
sw_y  = oy + 10.8;               // tam theo y (board y 6.5..15.1 mat duoi trong)
sw_zc = floor_t + 0.3 + 1.8;     // than 8.6(y) x 3.5(x) x 3.6(z), can 1.5 dai 3mm qua tuong
sw_L = 8.6;  sw_X = 3.5;  sw_Z = 3.6;  sw_trav = 1.0;
sr = [sw_y-4.5, sw_y+4.5, sw_zc-2.3, sw_zc+2.3];   // hoc lom ngoai (y0,y1,z0,z1)
module switch_cradle() {
    for (e=[-1,1]) translate([wall-0.01, sw_y+e*(sw_L/2+0.4)-0.4, floor_t-0.01]) cube([sw_X+0.3, 0.8, sw_Z+0.6]);
    translate([wall-0.01, sw_y-sw_L/2-0.4, floor_t-0.01]) cube([sw_X+0.3, sw_L+0.8, 0.31]);
}
module switch_cut() {
    translate([-1, sr[0], sr[2]]) cube([1+1.1, sr[1]-sr[0], sr[3]-sr[2]]);                          // hoc lom
    translate([-1, sw_y-0.75-sw_trav-0.3, sw_zc-1.0]) cube([wall+1.1, 1.5+2*sw_trav+0.6, 2.0]);      // khe can
    translate([-0.01, sw_y, sr[3]+1.6]) rotate([90,0,90]) mirror([1,0,0]) linear_extrude(0.45)
        text("ON          OFF", size=1.7, halign="center", valign="center", font="Liberation Sans:style=Bold");
}

// ------------------------------------------------ vit M3x12 DIN 7991: dk 6.0, k 1.7
cs_d = 6.2;  cs_k = 1.6;  cs_hole = 3.3;
scr_L = 12;
// ------------------------------------------------ nap sau
module back_shell() difference() {
    union() {
        intersection() { body_outer(); translate([-1,-1,-1]) cube([W+2,H+2,z_split+1]); }
        translate([0,0,z_split-0.01]) linear_extrude(lip_h)
            difference() { profile(-wall/2-tol/2); profile(-wall); }
    }
    translate([0,0,floor_t]) linear_extrude(T) inner2d();
}
logo_w = 26;  logo_y = oy + 31;  logo_d = 0.8;
module back_half() {
    difference() {
        union() {
            back_shell();
            battery_box();
            lanyard_block();
            switch_cradle();
            for (h=holes) at(h, floor_t-0.01) cylinder(d=6.6, h=bottom_clear+0.01);
        }
        port_cuts();
        side_door_cut(door_R); side_door_cut(door_L);
        bat_door_cut();
        lanyard_cut();
        switch_cut();
        for (h=holes) at(h) {
            translate([0,0,-1]) cylinder(d=cs_hole, h=z_pcb_bot+2);
            translate([0,0,-0.01]) cylinder(d1=cs_d, d2=cs_d-2*cs_k, h=cs_k+0.01);
            translate([0,0,-1]) cylinder(d=cs_d, h=1.01);
        }
        at(j9_c, 0.6) translate([-6,-2.6,0]) cube([12,5.2,2]);              // ha san duoi J9 (cam chan duc cong)
        for (i=[-1.5:1:1.5], j=[-1.5:1:1.5]) at(buzz+[i*2.0,j*2.0], -1) cylinder(d=1.2, h=floor_t+2, $fn=16);
        translate([W/2, logo_y, -1]) linear_extrude(1+logo_d) logo2d(0);
        translate([W/2, oy+11.4, -1]) mirror([1,0,0]) linear_extrude(1+0.4)
            text("AK BASE KIT  STM32L151", size=2.2, halign="center", valign="center", font="Liberation Sans:style=Bold");
    }
}

// ------------------------------------------------ logo
module logo2d(o=0) mirror([1,0,0]) offset(delta=o) resize([logo_w,0], auto=true) import("ak_foundation_logo.svg", center=true);
module logo_inlay() linear_extrude(logo_d-0.05) mirror([1,0,0]) logo2d(-0.08);

// ------------------------------------------------ man hinh phang: kinh trong + khung den
lens_t = 1.0;
lens_r = [8.9, 51.6, 19.6, 55.0];          // kinh (toa do board), nam trong ranh phang mat vo
win_r  = grow(lens_r, -0.8);               // lo xuyen panel, vanh do kinh 0.8
z_glass = z_split + oled_t + oled_tape;   // mat kinh OLED
z_lens  = T - lens_t;                      // mat duoi kinh trong
bz_in_b = grow(act, 0.75);                 // mieng duoi khung = vung active + 0.75
bz_in_t = grow(win_r, -0.8);               // mieng tren khung
bz_sh   = [win_r[0]-1.0, glass[1]-0.02, win_r[2]-1.0, win_r[3]+1.0];   // vai khung duoi panel (phai: ne Grove)
module slab(r4, z0, z1, rad=0.6) translate([0,0,z0]) linear_extrude(z1-z0) rrect2(r4, rad);
module bezel() difference() {
    union() {
        slab(bz_sh, z_glass, z_in_top-0.1, 1.0);
        slab(grow(win_r,-0.15), z_glass, z_lens-0.1, 1.05);
    }
    hull() {
        slab(bz_in_b, z_glass-0.01, z_glass, 0.4);
        slab(bz_in_t, z_in_top-0.3, z_lens, 0.4);
    }
}
module lens() translate([0,0,z_lens]) linear_extrude(lens_t) offset(delta=-0.1) rrect2(lens_r, 2.0);

// ------------------------------------------------ mu phim in thap (thay mu den)
kcap_d = 9.0;  kcap_hole = 9.6;  kcap_fl = 11.0;  fl_t = 0.7;
rcap_d = 5.0;  rcap_hole = 5.6;  rcap_fl = 7.0;
kcap_top = max(T+1.2, act_top+0.8);
rcap_top = max(T+0.6, act_top+0.8);
cap_bot  = z_in_top - 0.05 - fl_t;
module cap_shape(d, fl, top) difference() {
    union() {
        cylinder(d=fl, h=fl_t);
        cylinder(d=d, h=top-cap_bot-0.5);
        translate([0,0,top-cap_bot-0.5]) cylinder(d1=d, d2=d-1.0, h=0.5);
    }
    translate([0,0,-0.01]) cylinder(d=4.0, h=act_top-cap_bot+0.01, $fn=32);
}
module caps() {
    for (b=btns) at(b, cap_bot) cap_shape(kcap_d, kcap_fl, kcap_top);
    at(rst, cap_bot) cap_shape(rcap_d, rcap_fl, rcap_top);
}

// ------------------------------------------------ chu ky
module signature2d() {
    if (SIG_SVG != "") resize([SIG_W,0], auto=true) import(SIG_SVG, center=true);
    else resize([SIG_W,0], auto=true) text(SIGNATURE, size=10, font=SIG_FONT, halign="center", valign="center");
}
module screws() for (h=holes) at(h) {
    difference() {
        union() { cylinder(d1=6.0, d2=3.0, h=1.7, $fn=48); cylinder(d=3.0, h=scr_L, $fn=32); }
        translate([0,0,-0.01]) cylinder(d=2.3, h=1.2, $fn=6);
    }
}
// ------------------------------------------------ nap truoc
key_hole  = KEEP_CAPS ? key_d+0.8  : kcap_hole;
rkey_hole = KEEP_CAPS ? rkey_d+0.8 : rcap_hole;
module front_half() {
    difference() {
        union() {
            difference() {
                intersection() { body_outer(); translate([-1,-1,z_split]) cube([W+2,H+2,T]); }
                translate([0,0,-1]) linear_extrude(z_in_top+1) inner2d();
                translate([0,0,z_split-1]) linear_extrude(lip_h+tol+1) profile(-wall/2+tol/2);
            }
            for (h=holes) at(h, z_split) cylinder(d=6.6, h=top_clear+0.01);
            for (l=leds) at(l, z_split+1.2) cylinder(d=3.0, h=z_in_top-z_split-1.2+0.01);
            for (cy=[cellA_y, cellB_y]) translate([bx0+7, cy-0.6, cell_z+aaa_d/2+0.25]) cube([bx1-bx0-14, 1.2, z_in_top-cell_z-aaa_d/2-0.24]);  // gan giu pin
        }
        port_cuts();
        side_door_cut(door_R); side_door_cut(door_L);
        for (h=holes) at(h, z_split-1) cylinder(d=2.7, h=top_clear+1+panel_t-0.4);
        // man hinh phang
        translate([0,0,z_lens]) linear_extrude(5) rrect2(lens_r, 2.0);
        translate([0,0,z_in_top-1]) linear_extrude(5) rrect2(win_r, 1.2);
        // lo phim rieng
        for (b=btns) {
            at(b, z_in_top-1) cylinder(d=key_hole, h=panel_t+2);
            at(b, T-0.3) cylinder(d1=key_hole, d2=key_hole+0.6, h=0.31);
        }
        at(rst, z_in_top-1) cylinder(d=rkey_hole, h=panel_t+2);
        at(rst, T-0.3) cylinder(d1=rkey_hole, d2=rkey_hole+0.6, h=0.31);
        for (l=leds) at(l, z_split+1.0) cylinder(d=1.6, h=T);
        at(btns[0]+[0,-key_hole/2-1.7], T-0.45) linear_extrude(1) polygon([[-1.3,0.85],[1.3,0.85],[0,-0.85]]);
        at(btns[1]+[0,-key_hole/2-1.7], T-0.45) linear_extrude(1) polygon([[-1.3,-0.85],[1.3,-0.85],[0,0.85]]);
        at(btns[2]+[0,-key_hole/2-1.7], T-0.45) linear_extrude(1)
            text("OK", size=1.8, halign="center", valign="center", font="Liberation Sans:style=Bold");
        // chu ky nam ngang (phan cam, tren hop pin)
        translate([W/2, chin/2+0.3, T-SIG_DEPTH]) linear_extrude(SIG_DEPTH+1) signature2d();
        // dau cuc pin o mat trong (nhin qua lo nap pin)
        for (m=[[bx0+3.5, cellA_y, "+"], [bx1-3.5, cellA_y, "-"], [bx0+3.5, cellB_y, "-"], [bx1-3.5, cellB_y, "+"]])
            translate([m[0], m[1], z_in_top-0.4]) mirror([1,0,0]) linear_extrude(1)
                text(m[2], size=5, halign="center", valign="center", font="Liberation Sans:style=Bold");
    }
}

// ------------------------------------------------ mo hinh kit + linh kien them (kiem tra va cham)
module comps_top() {
    at(oled_c, z_split) translate([-oled_sz[0]/2,-oled_sz[1]/2,0]) cube([oled_sz[0],oled_sz[1],oled_t+oled_tape]);
    for (b=concat(btns,[rst])) at(b, z_split) { translate([-3,-3,0]) cube([6,6,sw_body]); cylinder(d=3.5, h=sw_top); }
    if (KEEP_CAPS) {
        for (b=btns) at(b, z_split+sw_top) cylinder(d=key_d, h=key_top-sw_top);
        at(rst, z_split+sw_top) cylinder(d=rkey_d, h=rkey_top-sw_top);
    }
    if (GROVE) for (y=grove_c) at([55.6,y], z_split) translate([-4.4,-4.95,0]) cube([8.8,9.9,grove_h]);
    for (l=leds) at(l, z_split) translate([-0.8,-0.4,0]) cube([1.6,0.8,0.8]);
}
module comps_bot() {
    zb = z_pcb_bot;
    at([57.2, usb_y], zb-3.26) translate([-4.3,-4.47,0]) cube([8.6,8.94,3.26]);
    for (y=qwiic_r) at([56.72,y], zb-2.95) translate([-2.1,-3,0]) cube([4.25,6,2.95]);
    for (y=qwiic_l) at([3.147,y], zb-2.95) translate([-2.15,-3,0]) cube([4.25,6,2.95]);
    at(j9_c, zb-4.3) translate([-5,-2,0]) cube([10,4,4.3]);
    at([43.0,30.0], zb-4.3) translate([-2,-5,0]) cube([4,10,4.3]);
    at([30.36,10.1], zb-4.1) translate([-7.7,-7.1,0]) cube([15.4,14.2,4.1]);
    at(buzz, zb-3.0) translate([-4.25,-4.25,0]) cube([8.5,8.5,3.0]);
    at([30.0,43.97], zb-2.0) translate([-8.5,-2.5,0]) cube([17,5,2.0]);
}
module pcb() difference() {
    at([0,0], z_pcb_bot) linear_extrude(pcb_t) offset(r=3) offset(delta=-3) square(60);
    for (h=holes) at(h, z_pcb_bot-1) cylinder(d=3.2, h=5);
}
module kit() { pcb(); comps_top(); comps_bot(); }
module cells() for (cy=[cellA_y, cellB_y]) translate([bx0+2.2, cy, cell_z]) rotate([0,90,0]) cylinder(d=aaa_d, h=aaa_len);
module extras() {
    cells();
    translate([wall+0.1, sw_y-sw_L/2, sw_zc-sw_Z/2]) cube([sw_X, sw_L, sw_Z]);            // than SS12D00G3
    translate([wall+0.1-3.0, sw_y-0.75+sw_trav, sw_zc-0.75]) cube([3.0, 1.5, 1.5]);     // can gat (vi tri ON)
    at([boost[0], boost[1]], floor_t+0.05) cube([boost[2], boost[3], boost[4]]);        // mach tang ap
}

// ------------------------------------------------ bang mau xem truoc (chi de render)
pal = SCHEME=="silver" ? ["#c3c6cb","#b6b9bf","#3a3b41","#3a3b41",1] :
      SCHEME=="red"       ? ["#c8203a","#b31b33","#262629","#f1f1f1",1] :
      SCHEME=="yellow"    ? ["#f2c42a","#e2b521","#262629","#262629",1] :
      SCHEME=="green"     ? ["#2f9a53","#288746","#1f1f22","#f1f1f1",1] :
      SCHEME=="black"     ? ["#2b2b2f","#232327","#111113","#a7a7ad",1] :
      SCHEME=="white"     ? ["#eeeee9","#e3e3dd","#2a2a2e","#2a2a2e",1] :
      SCHEME=="clear"     ? ["#d9dee5","#cfd5dc","#2a2a2e","#2a2a2e",0.55] :
      SCHEME=="berry"     ? ["#c9245f","#b31f54","#3a1424","#f1f1f1",1] :
      SCHEME=="kiwi"      ? ["#93c83e","#82b334","#26331a","#26331a",1] :
      SCHEME=="teal"      ? ["#1fa3a0","#178a87","#123332","#e6f5f4",1] :
      SCHEME=="purple"    ? ["#6b4aa8","#5b3d93","#2a1f3d","#e3dcf3",0.8] :
                                ["#c6c3ba","#bbb8ae","#585a6c","#585a6c",1];
module colored_assembly() {
    color(pal[1]) back_half();  color(pal[1]) bat_door();
    color(pal[0]) front_half(); color(pal[2]) bezel();  color("#cfe8ff", 0.35) lens();
    color(pal[0]) side_door_placed(door_R); color(pal[0]) side_door_placed(door_L);
    color(pal[3]) translate([W/2, logo_y, -0.02]) mirror([1,0,0]) logo_inlay();
    if (!KEEP_CAPS) color(pal[2]) caps();
}

// ------------------------------------------------ output
if (PART=="assembly") { colored_assembly(); color("#1d6b34") pcb(); color("#222") { comps_top(); comps_bot(); } }
if (PART=="front")    translate([0,0,T]) mirror([0,0,1]) front_half();
if (PART=="back")     back_half();
if (PART=="bezel")    translate([0,0,z_lens]) mirror([0,0,1]) bezel();
if (PART=="lens")     translate([0,0,-z_lens]) lens();
if (PART=="bat_door") bat_door();
if (PART=="door_r")   side_door_print(door_R);
if (PART=="door_l")   side_door_print(door_L);
if (PART=="logo_inlay") logo_inlay();
if (PART=="key_cap")  cap_shape(kcap_d, kcap_fl, kcap_top);
if (PART=="rst_cap")  cap_shape(rcap_d, rcap_fl, rcap_top);
if (PART=="lens_2d")  projection() lens();
if (PART=="front_raw") front_half();
if (PART=="bezel_raw") bezel();
if (PART=="lens_raw")  lens();
if (PART=="caps_raw")  caps();
if (PART=="door_r_raw") side_door_placed(door_R);
if (PART=="door_l_raw") side_door_placed(door_L);
if (PART=="screws_raw") screws();
if (PART=="kit_raw") kit();
if (PART=="extras_raw") extras();
if (PART=="cells_raw") cells();
if (PART=="inlay_raw") translate([W/2, logo_y, -0.02]) mirror([1,0,0]) logo_inlay();
// kiem tra va cham (phai rong)
if (PART=="check_front")  intersection() { front_half(); union(){ kit(); extras(); } }
if (PART=="check_back")   intersection() { back_half();  union(){ kit(); extras(); } }
if (PART=="check_bezel")  intersection() { bezel();      union(){ kit(); extras(); front_half(); lens(); } }
if (PART=="check_caps")   intersection() { caps();       union(){ kit(); front_half(); bezel(); } }
if (PART=="check_doors")  intersection() { union(){ side_door_placed(door_R); side_door_placed(door_L); bat_door(); }
                                            union(){ kit(); extras(); front_half(); back_half(); } }
if (PART=="check_shells") intersection() { front_half(); back_half(); }
if (PART=="check_lens")   intersection() { lens(); front_half(); }
if (PART=="check_screws") intersection() { screws(); union(){ kit(); extras(); } }
echo(str("V7 POCKET | GROVE=", GROVE, " | VO: ", W, " x ", H, " x ", T, " mm | z_split ", z_split, " z_in_top ", z_in_top,
         " | phim nho ", kcap_top-T, " | RESET nho ", rcap_top-T, " | pin z ", cell_z-aaa_d/2, "..", cell_z+aaa_d/2));
// duong truot nap (phai rong)
if (PART=="check_slide") intersection() {
    union() {
        for (dy=[3:6:66]) translate([0,dy,0]) { side_door_placed(door_R); side_door_placed(door_L); }
        for (dy=[3:5:30]) translate([0,-dy,0]) bat_door();
    }
    union() { front_half(); back_half(); kit(); extras(); }
}
