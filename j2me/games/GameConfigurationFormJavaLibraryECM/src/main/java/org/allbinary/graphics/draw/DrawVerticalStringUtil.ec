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
// package org.allbinary.graphics.draw
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringUtil"
import "Anchor"
import "NullUtil"
import "OpenGLFeatureUtil"
import "Font"
import "J2MEUtil"
import "AndroidUtil"
import "Graphics"
import "PreLogUtil"
import "StringMaker"

public class DrawVerticalStringUtil : JObject
{
public:
   JString EMPTY_STRING;
   int anchor;
   int charHeight;
   int offsetY;
   int * offsetXArray;

   void jfields_DrawVerticalStringUtil()
   {
      StringUtil jtemp1;
      NullUtil jtemp2;
    jtemp1 = StringUtil_getInstance();
    this.EMPTY_STRING = jtemp1.EMPTY_STRING;
    this.anchor = (Anchor_jclinit(), Anchor_TOP_LEFT);
    jtemp2 = NullUtil_getInstance();
    this.offsetXArray = jtemp2.NULL_INT_ARRAY;
   }

   DrawVerticalStringUtil jinit_DrawVerticalStringUtil_0()
   {
      jinit_JObject_0();
      jfields_DrawVerticalStringUtil();
      return this;
   }
   virtual void updateMeasurement(Graphics graphics, JString string)
   {
        OpenGLFeatureUtil openGLFeatureUtil;
        Font font;
        int size;
        uint16 aChar;
        int * offsetXArray;
        openGLFeatureUtil = OpenGLFeatureUtil_getInstance();
        font = graphics.getFont_0();
        this.charHeight = font.getHeight_0();
        this.offsetY = 0;
        if (J2MEUtil_isHTML()) {
            this.charHeight += 1;
        } else if (openGLFeatureUtil.isAnyThreed()) {
            this.charHeight += 2;
            if (AndroidUtil_isAndroid()) {
            } else {
                this.offsetY = 2 + (this.charHeight * 2 / 3);
            }
        }
        size = string.length();
        aChar = 0;
        offsetXArray = ((int *) JR_newArray(sizeof(int), size));
        { int index; for (index = size - 1; index >= 0; index--) {
            aChar = string.charAt(index);
            if (openGLFeatureUtil.isAnyThreed()) {
                offsetXArray[JR_index((void *)(offsetXArray), index)] = font.charWidth_1_char(aChar) / 2;
            }
        } }
        this.offsetXArray = offsetXArray;
   }
   virtual void paintVerticle(Graphics graphics, JString string, int x, int y, int anchor)
   {
        int size;
        uint16 aChar;
        size = string.length();
        aChar = 0;
        { int index; for (index = size - 1; index >= 0; index--) {
            aChar = string.charAt(index);
            graphics.drawChar_4_charintintint(aChar, x + this.offsetXArray[JR_index((void *)(this.offsetXArray), index)], y + (this.charHeight * index) + this.offsetY, anchor);
        } }
   }
   virtual void drawCenterString(Graphics graphics, JString string, int offset, int length, int x, int y)
   {
      Font jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
        int width;
        jtemp3 = graphics.getFont_0();
        width = (jtemp3.substringWidth_3_Stringintint(string, offset, length) >> 1);
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            graphics.drawSubstring_6_Stringintintintintint(string, offset, length, x - width, y, this.anchor);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp10 = (StringMaker { }).jinit_StringMaker_0();
            jtemp9 = jtemp10.append(JR_lit("Exception: stringLength: "));
            jtemp8 = jtemp9.appendint(string.length());
            jtemp7 = jtemp8.append(JR_lit(" offset: "));
            jtemp6 = jtemp7.appendint(offset);
            jtemp5 = jtemp6.append(JR_lit(" currentLength: "));
            jtemp4 = jtemp5.appendint(length);
            PreLogUtil_put(jtemp4.toString(), this, JR_lit("drawCenterString"));
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void drawCenterStrings(Graphics graphics, JString * stringArray, int maxWidth, int x, int y)
   {
      Font jtemp11;
      int jtemp12;
        int extraLines;
        extraLines = 0;
        { int index; for (index = 0; index < JR_len(stringArray); index++) {
            JString string;
            string = stringArray[JR_index((void *)(stringArray), index)];
            if (string != this.EMPTY_STRING) {
                int width;
                int minTotalLines;
                int linePortion;
                int offset;
                int currentLength;
                int size;
                jtemp11 = graphics.getFont_0();
                width = jtemp11.stringWidth_1_String(string);
                minTotalLines = 1;
                if (width > maxWidth) {
                    minTotalLines = (width / maxWidth) + 1;
                }
                linePortion = string.length() / minTotalLines;
                offset = 0;
                currentLength = linePortion;
                size = string.length();
                while (offset < size) {
                    if (offset + currentLength > size) {
                        currentLength = size - offset;
                    }
                    if (offset + currentLength != size) {
                        while (currentLength > 0 && stringArray[JR_index((void *)(stringArray), index)].charAt(offset + currentLength) != ((uint16) ' ')) {
                            currentLength--;
                        }
                        if (currentLength <= 4) {
                            currentLength = linePortion;
                        }
                    }
                    jtemp12 = extraLines; extraLines++;
                    this.drawCenterString(graphics, string, offset, currentLength, x, y + ((index + jtemp12) * this.charHeight));
                    offset = offset + currentLength;
                    currentLength = linePortion;
                }
                extraLines--;
            }
        } }
   }
};

DrawVerticalStringUtil DrawVerticalStringUtil_instance;

void DrawVerticalStringUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DrawVerticalStringUtil_instance = (DrawVerticalStringUtil { }).jinit_DrawVerticalStringUtil_0();
}

DrawVerticalStringUtil DrawVerticalStringUtil_getInstance()
{
        return (DrawVerticalStringUtil_jclinit(), DrawVerticalStringUtil_instance);
}


