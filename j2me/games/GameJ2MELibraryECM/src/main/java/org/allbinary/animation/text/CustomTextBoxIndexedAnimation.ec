/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.animation.text
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "IndexedAnimation"
import "RawKeyEventListener"
import "UpdateMyFontInterface"
import "TextInterface"
import "CustomTextBox"
import "StringUtil"
import "TextChangeListener"
import "AnimationBehavior"
import "BasicColor"
import "Font"
import "Graphics"

public class CustomTextBoxIndexedAnimation : IndexedAnimation
{
public:
   CustomTextBox customTextBox;
   JString lastText;
   bool hasChanged;
   TextChangeListener textChangeListener;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "RawKeyEventListener") || !strcmp(jname, "UpdateMyFontInterface") || !strcmp(jname, "TextInterface") || IndexedAnimation::jimplements(jname);
   }

   void jfields_CustomTextBoxIndexedAnimation()
   {
      StringUtil jtemp1;
    jtemp1 = StringUtil_getInstance();
    this.lastText = jtemp1.INIT_STRING;
    this.hasChanged = true;
    this.textChangeListener = TextChangeListener_getInstance();
   }
   CustomTextBoxIndexedAnimation jinit_CustomTextBoxIndexedAnimation_1(CustomTextBox customTextBox)
   {
      {
        jinit_IndexedAnimation_1(AnimationBehavior_getInstance());
        jfields_CustomTextBoxIndexedAnimation();
        this.customTextBox = customTextBox;
      }
      return this;
   }
   virtual void setBasicColorP(BasicColor basicColor)
   {
      ABTextFieldItem jtemp2;
        jtemp2 = this.customTextBox.getTextFieldItem();
        jtemp2.setForegroundBasicColorP(basicColor);
   }
   virtual void setBackgroundBasicColorP(BasicColor basicColor)
   {
      ABTextFieldItem jtemp3;
        jtemp3 = this.customTextBox.getTextFieldItem();
        jtemp3.setBackgroundBasicColorP(basicColor);
   }
   virtual void setTextWithOnMeasure(JString text, TextChangeListener textChangeListener)
   {
        this.setText(text);
        this.textChangeListener = textChangeListener;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
        Font font;
        font = graphics.getFont();
        this.textChangeListener.onMeasure();
        this.textChangeListener = TextChangeListener_getInstance();
   }
   virtual void setText(JString text)
   {
      ABTextFieldItem jtemp4;
        if (this.lastText != text) {
            this.hasChanged = true;
            this.lastText = text;
            jtemp4 = this.customTextBox.getTextFieldItem();
            jtemp4.setString(text);
        }
   }
   virtual JString getText()
   {
      ABTextFieldItem jtemp5;
        jtemp5 = this.customTextBox.getTextFieldItem();
        return jtemp5.getString();
   }
   virtual void onEventRaw(int keyCode, int deviceId, bool repeated)
   {
        this.customTextBox.onEventRaw(keyCode, deviceId, repeated);
   }
   virtual int getFontHeight()
   {
      ABTextFieldItem jtemp6;
        jtemp6 = this.customTextBox.getTextFieldItem();
        return jtemp6.getFontHeight();
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        this.customTextBox.paintXY(graphics, x, y);
   }
   virtual void paintThreedXYZ(Graphics graphics, int x, int y, int z)
   {
   }
   virtual int getWidth()
   {
        return IndexedAnimation::getWidth();
   }
};


void CustomTextBoxIndexedAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


