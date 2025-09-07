from pathlib import Path
import gradio as gr
import pathlib

from rendercv.api import create_a_pdf_from_a_yaml_string
from rendercv.renderer.renderer import render_a_pdf_from_typst
def read_yaml_file_as_string(filepath):
     with open(filepath, 'r') as file:
         return file.read()

def write_string_to_file(content, filepath):
    with open(filepath, 'w') as file:
        file.write(content)

def process_text(yaml_string, tickle_box=False):  # Added tickle_box argument
    
    typst_output = 'test/CamiloTorresCV.typ'
    
    if tickle_box:
        print("Tickle box is checked, appending engineering resume style.")
        with open('engineering_resume_style.yaml', 'r') as tickle_file:
            tickle_content = tickle_file.read()   
        yaml_string += "\n" + tickle_content
    
    create_a_pdf_from_a_yaml_string(yaml_string, typst_output)
    
    print(f"Generated Typst file at: {typst_output}")
    p = pathlib.Path(typst_output)
    r = render_a_pdf_from_typst(p)
    print(f"Generated PDF file at: {r}")
    return 'test/CamiloTorresCV.pdf'


iface = gr.Interface(fn=process_text, inputs=["text", gr.Checkbox(label="Tickle Box")], outputs="file")


iface.launch(server_name="0.0.0.0", server_port=7860, share=True, share_name="CV_Render")

