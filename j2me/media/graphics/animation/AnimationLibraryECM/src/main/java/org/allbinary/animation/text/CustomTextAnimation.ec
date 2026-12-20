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
// package org.allbinary.animation.text
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TextAnimation"
import "TextInterface"
import "FontDebugFactory"
import "Font"
import "StringUtil"
import "AnimationBehavior"
import "Graphics"
import "TextChangeListener"

public class CustomTextAnimation : TextAnimation
{
public:
   FontDebugFactory fontDebugFactory;
   int fontSize;
   Font font;
   JString lastText;
   bool hasChanged;
   int textWidth;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TextInterface") || TextAnimation::jimplements(jname);
   }

   void jfields_CustomTextAnimation()
   {
      StringUtil jtemp1;
    this.fontDebugFactory = FontDebugFactory_getInstance();
    jtemp1 = StringUtil_getInstance();
    this.lastText = jtemp1.INIT_STRING;
    this.hasChanged = true;
   }
   CustomTextAnimation jinit_CustomTextAnimation_3(JString text, int fontSize, AnimationBehavior animationBehavior)
   {
      {
        jinit_TextAnimation_2(text, animationBehavior);
        jfields_CustomTextAnimation();
        this.fontSize = fontSize;
        this.font = Font_getFont_3_intintint((Font_jclinit(), Font_FACE_SYSTEM), (Font_jclinit(), Font_STYLE_PLAIN), fontSize);
      }
      return this;
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        Font existingFont;
        this.myFontProcessor.process(graphics);
        existingFont = graphics.getFont_0();
        this.fontDebugFactory.setFont(this.font, graphics);
        TextAnimation::paintXYNoUpdate(graphics, x, y);
        this.fontDebugFactory.setFont(existingFont, graphics);
   }
   virtual void setScale(float scaleX, float scaleY)
   {
        if (scaleX != scaleY) {
            JR_throw((RuntimeException { }).jinit_RuntimeException_0());
        }
        this.hasChanged = 1;
        this.font = Font_getFont_3_intintint((Font_jclinit(), Font_FACE_SYSTEM), (Font_jclinit(), Font_STYLE_PLAIN), ((int) (((float) this.fontSize) * scaleX)));
   }
   virtual void setTextWithOnMeasure(JString text, TextChangeListener textChangeListener)
   {
        TextAnimation::setTextWithOnMeasure(text, textChangeListener);
   }
   virtual void setText(JString text)
   {
        if (this.lastText != text) {
            this.hasChanged = 1;
            this.lastText = text;
            TextAnimation::setText(text);
        }
   }
   virtual JString getText()
   {
        return this.lastText;
   }
   virtual int getWidth()
   {
        if (this.hasChanged) {
            this.textWidth = this.font.stringWidth_1_String(this.textArrayP[JR_index((void *)(this.textArrayP), 0)]);
            this.hasChanged = 0;
        }
        return this.textWidth;
   }
   virtual int getFontHeight()
   {
        return this.font.getHeight_0();
   }
};


void CustomTextAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


