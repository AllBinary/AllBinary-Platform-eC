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
import "PreLogUtil"
import "StringMaker"
import "Graphics"

public class DrawStringUtil : JObject
{
public:
   JString EMPTY_STRING;
   int anchor;

   void jfields_DrawStringUtil()
   {
      StringUtil jtemp1;
    jtemp1 = StringUtil_getInstance();
    this.EMPTY_STRING = jtemp1.EMPTY_STRING;
    this.anchor = (Anchor_jclinit(), Anchor_TOP_LEFT);
   }

   DrawStringUtil jinit_DrawStringUtil_0()
   {
      jinit_JObject_0();
      jfields_DrawStringUtil();
      return this;
   }
   virtual void drawCenterString(Graphics graphics, JString string, int offset, int length, int x, int y)
   {
      Font jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
        int width;
        jtemp2 = graphics.getFont_0();
        width = (jtemp2.substringWidth_3_Stringintint(string, offset, length) >> 1);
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
            jtemp9 = (StringMaker { }).jinit_StringMaker_0();
            jtemp8 = jtemp9.append(JR_lit("Exception: stringLength: "));
            jtemp7 = jtemp8.appendint(string.length());
            jtemp6 = jtemp7.append(JR_lit(" offset: "));
            jtemp5 = jtemp6.appendint(offset);
            jtemp4 = jtemp5.append(JR_lit(" currentLength: "));
            jtemp3 = jtemp4.appendint(length);
            PreLogUtil_put(jtemp3.toString(), this, JR_lit("drawCenterString"));
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void drawCenterStrings(Graphics graphics, JString * stringArray, int maxWidth, int charHeight, int x, int y)
   {
      Font jtemp10;
      int jtemp11;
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
                jtemp10 = graphics.getFont_0();
                width = jtemp10.stringWidth_1_String(string);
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
                    jtemp11 = extraLines; extraLines++;
                    this.drawCenterString(graphics, string, offset, currentLength, x, y + ((index + jtemp11) * charHeight));
                    offset = offset + currentLength;
                    currentLength = linePortion;
                }
                extraLines--;
            }
        } }
   }
};

DrawStringUtil DrawStringUtil_instance;

void DrawStringUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DrawStringUtil_instance = (DrawStringUtil { }).jinit_DrawStringUtil_0();
}

DrawStringUtil DrawStringUtil_getInstance()
{
        return (DrawStringUtil_jclinit(), DrawStringUtil_instance);
}


