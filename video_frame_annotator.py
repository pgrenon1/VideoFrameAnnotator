import cv2
import numpy as np
import argparse
import os
import tkinter as tk
from tkinter import ttk

def create_progress_window(total_frames):
    window = tk.Tk()
    window.title("Processing Video")
    window.geometry('300x150')
    
    label = ttk.Label(window, text="Processing frames...")
    label.pack(pady=10)
    
    progress = ttk.Progressbar(window, length=200, mode='determinate', maximum=total_frames)
    progress.pack(pady=10)
    
    return window, progress

def add_frame_numbers(input_video, output_video=None):
    # Generate output filename if not provided
    if output_video is None:
        # Split the input path into base and extension
        base, ext = os.path.splitext(input_video)
        output_video = f"{base}_f{ext}"
    
    # Open the video file
    cap = cv2.VideoCapture(input_video)
    
    # Get video properties
    width = int(cap.get(cv2.CAP_PROP_FRAME_WIDTH))
    height = int(cap.get(cv2.CAP_PROP_FRAME_HEIGHT))
    fps = int(cap.get(cv2.CAP_PROP_FPS))
    total_frames = int(cap.get(cv2.CAP_PROP_FRAME_COUNT))
    
    # Create VideoWriter object
    fourcc = cv2.VideoWriter_fourcc(*'mp4v')
    out = cv2.VideoWriter(output_video, fourcc, fps, (width, height))
    
    frame_count = 0
    
    # Create progress window
    window, progress = create_progress_window(total_frames)
    
    while cap.isOpened():
        ret, frame = cap.read()
        if not ret:
            break
            
        frame_count += 1
        
        # Add frame number text
        text = f'Frame: {frame_count}'
        font = cv2.FONT_HERSHEY_SIMPLEX
        font_scale = 1
        font_thickness = 2
        
        # Get text size
        (text_width, text_height), _ = cv2.getTextSize(text, font, font_scale, font_thickness)
        
        # Calculate position (bottom right corner with padding)
        padding = 10
        text_x = width - text_width - padding
        text_y = height - padding
        
        # Add white background for better visibility
        cv2.putText(frame, text, (text_x, text_y), font, font_scale, (255, 255, 255), 
                    font_thickness + 1)  # Thicker black outline
        cv2.putText(frame, text, (text_x, text_y), font, font_scale, (0, 0, 0), 
                    font_thickness)  # Black text
        
        # Write the frame
        out.write(frame)
        
        # Update progress
        progress.step(1)
        window.update()
    
    # Close progress window
    window.destroy()
    
    # Release everything
    cap.release()
    out.release()
    cv2.destroyAllWindows()
    
    print("Video processing completed!")

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description='Add frame numbers to a video')
    parser.add_argument('-i', '--input', required=True, help='Input video path')
    parser.add_argument('-o', '--output', required=False, help='Output video path (optional)')
    
    args = parser.parse_args()
    add_frame_numbers(args.input, args.output) 