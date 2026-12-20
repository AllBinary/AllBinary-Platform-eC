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
// package org.allbinary.graphics.form.item
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GameCommandCanvas"
import "RawKeyEventListener"
import "ABTextFieldItem"
import "StringUtil"
import "TextItemVisitor"
import "CommandListener"
import "Font"
import "BasicColor"
import "InputFactory"
import "StringMaker"
import "CommonSeps"
import "PlatformKeyFactory"
import "Input"
import "J2MEUtil"
import "Graphics"

public class CustomTextBox : GameCommandCanvas
{
public:
   ABTextFieldItem textFieldItem;
   InputFactory inputFactory;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "RawKeyEventListener") || GameCommandCanvas::jimplements(jname);
   }

   void jfields_CustomTextBox()
   {
    this.inputFactory = InputFactory_getInstance();
   }
   CustomTextBox jinit_CustomTextBox_8(JObject cmdListener, JString label, JString text, int maxSize, int constraints, Font font, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
   {
      {
        StringUtil stringUtil;
        ABTextFieldItem textFieldItem;
        jinit_GameCommandCanvas_4(cmdListener, label, backgroundBasicColor, foregroundBasicColor);
        jfields_CustomTextBox();
        stringUtil = StringUtil_getInstance();
        textFieldItem = (ABTextFieldItem { }).jinit_ABTextFieldItem_10(this, (TextItemVisitor { }).jinit_TextItemVisitor_0(), stringUtil.EMPTY_STRING, stringUtil.EMPTY_STRING, maxSize, 0, stringUtil.EMPTY_STRING, font, backgroundBasicColor, foregroundBasicColor);
        textFieldItem.setString(text);
        this.textFieldItem = textFieldItem;
        this.setTitle_1_String(label);
      }
      return this;
   }
   virtual void submit()
   {
   }
   virtual void onEventRaw(int keyCode, int deviceId, bool repeated)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
        jtemp3 = (StringMaker { }).jinit_StringMaker_0();
        jtemp2 = jtemp3.append(this.commonStrings.START);
        jtemp1 = jtemp2.appendint(keyCode);
        this.logUtil.putF(jtemp1.toString(), this, JR_lit("onEvent"));
        this.keyPressedByDevice(keyCode, deviceId);
   }
   virtual void keyPressed_1_int(int keyCode)
   {
        this.keyPressedByDevice(keyCode, 0);
   }
   virtual void keyReleased_1_int(int keyCode)
   {
        this.keyReleasedByDevice(keyCode, 0);
   }
   virtual void keyRepeated_1_int(int keyCode)
   {
        this.keyRepeatedByDevice(keyCode, 0);
   }
   virtual void keyPressedByDevice(int keyCode, int deviceId)
   {
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      CommonSeps jtemp7;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            PlatformKeyFactory platformKeyFactory;
            Input input;
            jtemp7 = CommonSeps_getInstance();
            jtemp6 = (StringMaker { }).jinit_StringMaker_0();
            jtemp5 = jtemp6.append(jtemp7.SPACE);
            jtemp4 = jtemp5.appendint(keyCode);
            this.logUtil.putF(jtemp4.toString(), this, this.gameInputStrings.KEY_PRESSED);
            platformKeyFactory = PlatformKeyFactory_getInstance();
            input = this.inputFactory.getInstanceById(keyCode);
            if (platformKeyFactory.isSubmission(input)) {
                this.submit();
            } else {
                this.textFieldItem.keyPressed(keyCode);
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.gameInputStrings.KEY_PRESSED, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void keyReleasedByDevice(int keyCode, int deviceId)
   {
   }
   virtual void paint_1_Graphics(Graphics graphics)
   {
      Font jtemp8;
        graphics.setColor_1_int(this.backgroundColor);
        graphics.fillRect_4_intintintint(0, 0, this.displayInfo.getLastWidth(), this.displayInfo.getLastHeight());
        graphics.setColor_1_int(this.foregroundColor);
        if (!J2MEUtil_isJ2ME()) {
            graphics.drawString_4_Stringintintint(this.getTitle_0(), 8, 1, 0);
        }
        jtemp8 = graphics.getFont_0();
        this.paintXY(graphics, 8, jtemp8.getHeight_0() + 2);
        GameCommandCanvas::paint_1_Graphics(graphics);
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        this.textFieldItem.paintXY(graphics, x, y);
   }
   virtual ABTextFieldItem getTextFieldItem()
   {
        return this.textFieldItem;
   }
};


void CustomTextBox_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


