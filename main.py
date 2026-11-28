import customtkinter as ctk

from app.ui.app_window import App

if __name__ == "__main__":
    ctk.set_appearance_mode("light")
    App().mainloop()
    print("Application closed.")