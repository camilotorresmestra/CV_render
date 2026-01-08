from pathlib import Path
import gradio as gr
import pathlib
import os
from rendercv.api import create_a_pdf_from_a_yaml_string
from rendercv.renderer.renderer import render_a_pdf_from_typst
def read_yaml_file_as_string(filepath):
     with open(filepath, 'r') as file:
         return file.read()

def write_string_to_file(content, filepath):
    with open(filepath, 'w') as file:
        file.write(content)

async def process_text(yaml_string, tickle_box=False):  # Added tickle_box argument
    # empty the typst output file if it already exists
    await os.system('rm -rf test')
    await os.mkdir('test')
    if tickle_box:
         print("Tickle box is checked, appending engineering resume style.")
         with open('engineering_resume_style.yaml', 'r') as tickle_file:
             tickle_content = tickle_file.read()   
         yaml_string += "\n" + tickle_content
    
    await write_string_to_file(yaml_string, 't.yaml')
    # os execute rendercv render command
    await os.system('rendercv render t.yaml -o test')
    return 'test/Camilo_Torres_Mestra_CV.pdf'


iface = gr.Interface(fn=process_text, inputs=["text", gr.Checkbox(label="Tickle Box")], outputs="file")


iface.launch(share=True)

