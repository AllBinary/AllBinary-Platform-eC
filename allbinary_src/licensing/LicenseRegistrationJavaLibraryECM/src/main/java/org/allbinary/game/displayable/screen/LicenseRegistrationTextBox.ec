/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.displayable.screen
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CustomTextBox"
import "LogUtil"
import "Command"
import "StringUtil"
import "SimpleTextPaintable"
import "BasicColorFactory"
import "Paintable"
import "NullPaintable"
import "TextField"
import "Font"
import "CommandListener"
import "BasicColor"
import "GameCommandsFactory"
import "VirtualKeyboardEventHandler"
import "Graphics"

public class LicenseRegistrationTextBox : CustomTextBox
{
public:
   LogUtil logUtil;
   Paintable pleaseWaitPaintable;
   Paintable paintable;

   void jfields_LicenseRegistrationTextBox()
   {
      BasicColorFactory jtemp3;
    this.logUtil = LogUtil_getInstance();
    jtemp3 = BasicColorFactory_getInstance();
    this.pleaseWaitPaintable = (SimpleTextPaintable { }).jinit_SimpleTextPaintable_2(this.commonStrings.PLEASE_WAIT, jtemp3.WHITE);
    this.paintable = NullPaintable_getInstance();
   }
   LicenseRegistrationTextBox jinit_LicenseRegistrationTextBox_3(JObject cmdListener, BasicColor backgrounBasicColor, BasicColor foregroundBasicColor)
   {
      StringUtil jtemp4;
      {
        jtemp4 = StringUtil_getInstance();
        jinit_CustomTextBox_8(cmdListener, JR_lit("Enter Registration Code:"), jtemp4.EMPTY_STRING, 60, (TextField_jclinit(), TextField_ANY), Font_getDefaultFont(), backgrounBasicColor, foregroundBasicColor);
        jfields_LicenseRegistrationTextBox();
      }
      return this;
   }
   virtual void initCommands(JObject cmdListener)
   {
      GameCommandsFactory jtemp5;
      GameCommandsFactory jtemp6;
        this.removeAllCommands();
        jtemp5 = GameCommandsFactory_getInstance();
        this.addCommand(jtemp5.CLOSE_AND_SHOW_GAME_CANVAS);
        jtemp6 = GameCommandsFactory_getInstance();
        this.addCommand(jtemp6.TOGGLE_KEYBOARD);
        this.addCommand((LicenseRegistrationTextBox_jclinit(), LicenseRegistrationTextBox_SUBMIT_COMMAND));
        this.setCommandListener(cmdListener);
   }
   virtual void open()
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            VirtualKeyboardEventHandler virtualKeyboardEventHandler;
            virtualKeyboardEventHandler = VirtualKeyboardEventHandler_getInstance();
            virtualKeyboardEventHandler.fireEvent(virtualKeyboardEventHandler.SHOW_EVENT);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("open"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
        CustomTextBox::open();
        this.paintable = NullPaintable_getInstance();
        this.repaint_0();
   }
   virtual void close()
   {
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            VirtualKeyboardEventHandler virtualKeyboardEventHandler;
            virtualKeyboardEventHandler = VirtualKeyboardEventHandler_getInstance();
            virtualKeyboardEventHandler.fireEvent(virtualKeyboardEventHandler.HIDE_EVENT);
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("open"), e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
        this.paintable = this.pleaseWaitPaintable;
        this.repaint_0();
        CustomTextBox::close();
   }
   virtual void paint(Graphics graphics)
   {
        CustomTextBox::paint(graphics);
        this.paintable.paint(graphics);
   }
   virtual void submit()
   {
        JObject commandListener;
        commandListener = this.getCustomCommandListener();
        ((void (*)(void *, void *, void *))JR_method(commandListener, "commandAction"))(commandListener, (LicenseRegistrationTextBox_jclinit(), LicenseRegistrationTextBox_SUBMIT_COMMAND), this);
   }
};

Command LicenseRegistrationTextBox_DISPLAY_COMMAND;
Command LicenseRegistrationTextBox_SUBMIT_COMMAND;

void LicenseRegistrationTextBox_jclinit()
{
   static bool jdone = false;
      StringUtil jtemp1;
      StringUtil jtemp2;
   if (jdone) return;
   jdone = true;
   jtemp1 = StringUtil_getInstance();
    
   LicenseRegistrationTextBox_DISPLAY_COMMAND = (Command { }).jinit_Command_4(JR_lit("Register"), jtemp1.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 3);
   jtemp2 = StringUtil_getInstance();
    
   LicenseRegistrationTextBox_SUBMIT_COMMAND = (Command { }).jinit_Command_4(JR_lit("Submit"), jtemp2.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 3);
}


