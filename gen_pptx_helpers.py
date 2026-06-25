"""Helper functions for AutoPlan PPTX generation."""
from pptx import Presentation
from pptx.util import Inches, Pt, Emu
from pptx.dml.color import RGBColor
from pptx.enum.text import PP_ALIGN, MSO_ANCHOR
from pptx.enum.shapes import MSO_SHAPE
import io, struct, zlib

# Colors
BG_DARK = RGBColor(0x0F, 0x17, 0x2A)
ACCENT_BLUE = RGBColor(0x38, 0xBD, 0xF8)
ACCENT_PURPLE = RGBColor(0xA7, 0x8B, 0xFA)
ACCENT_GREEN = RGBColor(0x4A, 0xDE, 0x80)
ACCENT_ORANGE = RGBColor(0xFB, 0xBF, 0x24)
WHITE = RGBColor(0xFF, 0xFF, 0xFF)
GRAY = RGBColor(0x94, 0xA3, 0xB8)
CARD_BG = RGBColor(0x1E, 0x29, 0x3B)

def set_slide_bg(slide, color=BG_DARK):
    bg = slide.background
    fill = bg.fill
    fill.solid()
    fill.fore_color.rgb = color

def add_shape_rect(slide, left, top, w, h, fill_color, alpha=None):
    shp = slide.shapes.add_shape(MSO_SHAPE.ROUNDED_RECTANGLE, left, top, w, h)
    shp.fill.solid()
    shp.fill.fore_color.rgb = fill_color
    shp.line.fill.background()
    shp.shadow.inherit = False
    return shp

def add_text_box(slide, left, top, w, h, text, font_size=18, color=WHITE, bold=False, align=PP_ALIGN.LEFT, font_name='Calibri'):
    txBox = slide.shapes.add_textbox(left, top, w, h)
    tf = txBox.text_frame
    tf.word_wrap = True
    p = tf.paragraphs[0]
    p.text = text
    p.font.size = Pt(font_size)
    p.font.color.rgb = color
    p.font.bold = bold
    p.font.name = font_name
    p.alignment = align
    return txBox

def add_bullet_list(slide, left, top, w, h, items, font_size=14, color=WHITE, bullet_color=ACCENT_BLUE):
    txBox = slide.shapes.add_textbox(left, top, w, h)
    tf = txBox.text_frame
    tf.word_wrap = True
    for i, item in enumerate(items):
        if i == 0:
            p = tf.paragraphs[0]
        else:
            p = tf.add_paragraph()
        p.text = f"▸ {item}"
        p.font.size = Pt(font_size)
        p.font.color.rgb = color
        p.font.name = 'Calibri'
        p.space_after = Pt(4)
    return txBox

def add_accent_line(slide, left, top, w, color=ACCENT_BLUE):
    line = slide.shapes.add_shape(MSO_SHAPE.RECTANGLE, left, top, w, Pt(3))
    line.fill.solid()
    line.fill.fore_color.rgb = color
    line.line.fill.background()
    return line

def add_notes(slide, text):
    notes_slide = slide.notes_slide
    notes_slide.notes_text_frame.text = text

def add_card(slide, left, top, w, h, title, items, accent=ACCENT_BLUE):
    add_shape_rect(slide, left, top, w, h, CARD_BG)
    add_accent_line(slide, left, top, Inches(0.6), accent)
    add_text_box(slide, left + Inches(0.15), top + Inches(0.1), w - Inches(0.3), Inches(0.4), title, 14, accent, True)
    add_bullet_list(slide, left + Inches(0.15), top + Inches(0.45), w - Inches(0.3), h - Inches(0.55), items, 11, GRAY)

def add_member_card(slide, left, top, num, name, color):
    w, h = Inches(4.3), Inches(0.55)
    add_shape_rect(slide, left, top, w, h, CARD_BG)
    add_accent_line(slide, left, top, Inches(0.4), color)
    add_text_box(slide, left + Inches(0.1), top + Inches(0.05), Inches(1), Inches(0.4), num, 10, GRAY, False)
    add_text_box(slide, left + Inches(1.1), top + Inches(0.05), Inches(3), Inches(0.4), name, 12, WHITE, True)
