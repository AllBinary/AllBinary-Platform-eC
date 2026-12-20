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
import "IndexedAnimation"
import "UpdateMyFontInterface"
import "UpdateMyFontProcessor"
import "MyFontProcessor"
import "StringUtil"
import "Anchor"
import "TextChangeListener"
import "AnimationBehavior"
import "Font"
import "SWTJOGLProcessor"
import "Graphics"
import "BasicArrayListD"
import "BasicArrayList"

public class TextAnimation : IndexedAnimation
{
public:
   MyFontProcessor updateMyFontProcessor;
   MyFontProcessor myFontProcessor;
   JString * textArrayP;
   int anchor;
   int fontHeight;
   int offsetY;
   TextChangeListener textChangeListener;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "UpdateMyFontInterface") || IndexedAnimation::jimplements(jname);
   }

   void jfields_TextAnimation()
   {
      StringUtil jtemp1;
    this.updateMyFontProcessor = (UpdateMyFontProcessor { }).jinit_UpdateMyFontProcessor_1(this);
    this.myFontProcessor = this.updateMyFontProcessor;
    jtemp1 = StringUtil_getInstance();
    this.textArrayP = jtemp1.ONE_EMPTY_STRING_ARRAY;
    this.anchor = (Anchor_jclinit(), Anchor_TOP_LEFT);
    this.fontHeight = 0;
    this.offsetY = 0;
    this.textChangeListener = TextChangeListener_getInstance();
   }
   TextAnimation jinit_TextAnimation_2(JString text, AnimationBehavior animationBehavior)
   {
      {
        jinit_IndexedAnimation_1(animationBehavior);
        jfields_TextAnimation();
        this.setText(text);
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
      SWTJOGLProcessor jtemp2;
        Font font;
        int adjustedFontHeight;
        font = graphics.getFont_0();
        this.fontHeight = font.getHeight_0();
        adjustedFontHeight = ((int) (-(((double) this.fontHeight) * 2.00)));
        jtemp2 = SWTJOGLProcessor_getInstance();
        this.offsetY = (jtemp2.isJOGL() ? adjustedFontHeight : 0);
        this.textChangeListener.onMeasure();
        this.textChangeListener = TextChangeListener_getInstance();
        this.myFontProcessor = MyFontProcessor_getInstance();
   }
   virtual void nextFrame()
   {
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        this.myFontProcessor.process(graphics);
        this.paintXYNoUpdate(graphics, x, y);
   }
   virtual void paintXYNoUpdate(Graphics graphics, int x, int y)
   {
        int size;
        this.basicSetColorUtil.setBasicColorP3(graphics, this.getBasicColorP(), this.getColor());
        size = JR_len(this.textArrayP);
        { int index; for (index = 0; index < size; index++) {
            graphics.drawString_4_Stringintintint(this.textArrayP[JR_index((void *)(this.textArrayP), index)], x, y + this.offsetY + (index * this.fontHeight), this.anchor);
        } }
   }
   virtual void setTextWithOnMeasure(JString text, TextChangeListener textChangeListener)
   {
        this.setText(text);
        this.textChangeListener = textChangeListener;
   }
   virtual void setText(JString text)
   {
      StringUtil jtemp3;
        BasicArrayList list;
        list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        if (text.length() > 0) {
            int index;
            int startIndex;
            int endIndex;
            index = 0;
            startIndex = 0;
            endIndex = 0;
            while (index >= 0) {
                startIndex = index;
                index = text.indexOfChar_2(((uint16) '\n'), startIndex);
                endIndex = index;
                if (index < 0) {
                    endIndex = text.length();
                }
                list.add(text.substring_2(startIndex, endIndex));
                if (index < 0) {
                    break;
                }
                index++;
            }
        }
        if (list.size() > 0) {
            JString * textArray;
            int size;
            textArray = ((JString *) JR_newArray(sizeof(JString), list.size()));
            size = list.size();
            { int index; for (index = 0; index < size; index++) {
                textArray[JR_index((void *)(textArray), index)] = ((JString)(list.get_(index)));
            } }
            this.textArrayP = textArray;
        } else {
            jtemp3 = StringUtil_getInstance();
            this.textArrayP = jtemp3.ONE_EMPTY_STRING_ARRAY;
        }
        this.myFontProcessor = this.updateMyFontProcessor;
   }
   virtual JString * getTextArray()
   {
        return this.textArrayP;
   }
   virtual int getFontHeight()
   {
        return this.fontHeight;
   }
};


void TextAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


