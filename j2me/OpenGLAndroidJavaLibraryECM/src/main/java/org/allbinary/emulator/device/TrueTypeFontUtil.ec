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
// package org.allbinary.emulator.device
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TrueTypeFontUtilBase"
import "LogUtil"
import "PreResourceImageUtil"
import "OpenGLESImage"
import "CommonStrings"
import "ResourceUtil"
import "File"
import "CanvasStrings"
import "FileOutputStream"
import "AndroidImageInterface"
import "Bitmap"
import "PreLogUtil"
import "Typeface"
import "Canvas"
import "Paint"
import "Rect"
import "AndroidImmutableImage"
import "Image"
import "GL10"
import "BasicColor"

//TTF
public class TrueTypeFontUtil : TrueTypeFontUtilBase
{
public:
   LogUtil logUtil;
   PreResourceImageUtil preResourceImageUtil;
   int realFontSize;
   OpenGLESImage fontImage;

   void jfields_TrueTypeFontUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.preResourceImageUtil = PreResourceImageUtil_getInstance();
    this.realFontSize = 18;
    this.fontImage = (OpenGLESImage_jclinit(), OpenGLESImage_NULL_OPENGL_IMAGE);
   }
   TrueTypeFontUtil jinit_TrueTypeFontUtil_0()
   {
      {
        jinit_TrueTypeFontUtilBase_1(1);
        jfields_TrueTypeFontUtil();
      }
      return this;
   }
   virtual void saveFontAtlasAsFile()
   {
      ResourceUtil jtemp2;
      CanvasStrings jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            CommonStrings commonStrings;
            File file;
            JString path;
            FileOutputStream fos;
            Bitmap bitmap;
            commonStrings = CommonStrings_getInstance();
            jtemp2 = ResourceUtil_getInstance();
            
            file = jtemp2.getContext().getFilesDir();
            jtemp3 = CanvasStrings_getInstance();
            path = JR_concat(JR_ofObject(file.getAbsolutePath()), JR_ofString(jtemp3.FONT_ATLAS));
            this.logUtil.putF(path, this, commonStrings.CONSTRUCTOR);
            fos = (FileOutputStream { }).jinit_FileOutputStream_1(path);
            bitmap = ((Bitmap)((void * (*)(void *))JR_method((((JObject)(this.fontImage.openGLBitmap.getImage()))), "getBitmap"))((((JObject)(this.fontImage.openGLBitmap.getImage())))));
            bitmap.compress(Bitmap_CompressFormat.PNG, 100, fos);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            PreLogUtil_putOE(commonStrings.EXCEPTION, this, commonStrings.EXCEPTION, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual Image getFontBitmapGL(JObject gl, JString filename, int cellSize, BasicColor basicColor)
   {
        if (this.fontImage == (OpenGLESImage_jclinit(), OpenGLESImage_NULL_OPENGL_IMAGE)) {
            int cellsPerRow2;
            int cellsPerRow3;
            int cellsPerRow4;
            int cellsPerRow5;
            int cellsPerRow6;
            int cellsPerRow7;
            Typeface typeface;
            int textureSize;
            Bitmap bitmap;
            Canvas canvas;
            Paint paint;
            int biggestHeight;
            Rect bounds;
            int x;
            int y;
            Image image;
            cellsPerRow2 = this.CELLS_PER_ROW * 2;
            cellsPerRow3 = this.CELLS_PER_ROW * 3;
            cellsPerRow4 = this.CELLS_PER_ROW * 4;
            cellsPerRow5 = this.CELLS_PER_ROW * 5;
            cellsPerRow6 = this.CELLS_PER_ROW * 6;
            cellsPerRow7 = this.CELLS_PER_ROW * 7;
            typeface = Typeface_DEFAULT;
            textureSize = this.getAsTextureSize(this.CELLS_PER_ROW * cellSize);
            bitmap = Bitmap_createBitmap(textureSize, textureSize, Bitmap_Config.ARGB_8888);
            canvas = (Canvas { }).jinit_Canvas_1(bitmap);
            paint = (Paint { }).jinit_Paint_0();
            paint.setTypeface(typeface);
            paint.setTextSize(((float) this.realFontSize));
            paint.setAlpha(((int) basicColor.alpha));
            paint.setColor(basicColor.intValue());
            biggestHeight = 0;
            bounds = (Rect { }).jinit_Rect_0();
            x = 0;
            y = 0;
            { int index; for (index = 0; index < this.size; index++) {
                this.characterArray[0] = this.pattern.charAt(index);
                paint.getTextBounds(this.characterArray, 0, 1, bounds);
                this._characterWidth[index] = bounds.right;
                if (bounds.bottom - bounds.top > biggestHeight) {
                    biggestHeight = bounds.bottom - bounds.top;
                }
                x = (index % this.CELLS_PER_ROW) * cellSize;
                x += (cellSize >> 1);
                x -= (this._characterWidth[index] >> 1);
                y = 0;
                if (index >= this.CELLS_PER_ROW) {
                    y += cellSize;
                }
                if (index >= cellsPerRow2) {
                    y += cellSize;
                }
                if (index >= cellsPerRow3) {
                    y += cellSize;
                }
                if (index >= cellsPerRow4) {
                    y += cellSize;
                }
                if (index >= cellsPerRow5) {
                    y += cellSize;
                }
                if (index >= cellsPerRow6) {
                    y += cellSize;
                }
                if (index >= cellsPerRow7) {
                    y += cellSize;
                }
                y += cellSize;
                y -= (cellSize >> 2);
                canvas.drawText(this.characterArray, 0, 1, ((float) x) - 3.0f, ((float) y) - 6.0f, paint);
            } }
            canvas.save();
            image = AndroidImmutableImage_create(bitmap);
            this.fontImage = ((OpenGLESImage)(this.preResourceImageUtil.encapsulate(image)));
            return this.fontImage;
        } else {
            return this.fontImage;
        }
   }
   virtual int * getFontWidths(JString filename, int fontSize)
   {
        Typeface typeface;
        Paint paint;
        Rect bounds;
        typeface = Typeface_DEFAULT;
        paint = (Paint { }).jinit_Paint_0();
        paint.setTypeface(typeface);
        paint.setTextSize(((float) fontSize));
        paint.setARGB(255, 255, 255, 255);
        bounds = (Rect { }).jinit_Rect_0();
        { int index; for (index = 0; index < this.size; index++) {
            this.characterArray[0] = this.pattern.charAt(index);
            paint.getTextBounds(this.characterArray, 0, 1, bounds);
            if (index < this.lastCapIndex) {
                if (this.characterArray[0] == ((uint16) '1')) {
                    this._characterWidth[index] = bounds.right + 3;
                } else if (this.characterArray[0] == ((uint16) 'J') || this.characterArray[0] == ((uint16) 'V') || this.characterArray[0] == ((uint16) '2') || this.characterArray[0] == ((uint16) '9') || this.characterArray[0] == ((uint16) 'I') || this.characterArray[0] == ((uint16) 'N') || this.characterArray[0] == ((uint16) 'U')) {
                    this._characterWidth[index] = bounds.right + 1;
                } else if (this.characterArray[0] == ((uint16) '4') || this.characterArray[0] == ((uint16) 'C') || this.characterArray[0] == ((uint16) 'E') || this.characterArray[0] == ((uint16) 'O')) {
                    this._characterWidth[index] = bounds.right - 2;
                } else if (this.characterArray[0] == ((uint16) 'B') || this.characterArray[0] == ((uint16) 'D') || this.characterArray[0] == ((uint16) 'G') || this.characterArray[0] == ((uint16) 'H') || this.characterArray[0] == ((uint16) 'T') || this.characterArray[0] == ((uint16) 'W')) {
                    this._characterWidth[index] = bounds.right - 3;
                } else if (this.characterArray[0] == ((uint16) 'A') || this.characterArray[0] == ((uint16) 'Q') || this.characterArray[0] == ((uint16) 'R')) {
                    this._characterWidth[index] = bounds.right - 5;
                } else if (this.characterArray[0] == ((uint16) 'M')) {
                    this._characterWidth[index] = bounds.right - 6;
                } else if (this.characterArray[0] == ((uint16) 'm')) {
                    this._characterWidth[index] = bounds.right - 8;
                } else {
                    this._characterWidth[index] = bounds.right;
                }
            } else {
                if (this.characterArray[0] == ((uint16) ' ')) {
                    this._characterWidth[index] = bounds.right + 10;
                } else if (this.characterArray[0] == ((uint16) 'l') || this.characterArray[0] == ((uint16) 'i') || this.characterArray[0] == ((uint16) 'j') || this.characterArray[0] == ((uint16) '.') || this.characterArray[0] == ((uint16) '!') || this.characterArray[0] == ((uint16) '|')) {
                    this._characterWidth[index] = bounds.right + 6;
                } else if (this.characterArray[0] == ((uint16) 'f') || this.characterArray[0] == ((uint16) 't') || this.characterArray[0] == ((uint16) 'u') || this.characterArray[0] == ((uint16) 'v')) {
                    this._characterWidth[index] = bounds.right + 1;
                } else if (this.characterArray[0] == ((uint16) 'r')) {
                    this._characterWidth[index] = bounds.right + 2;
                } else if (this.characterArray[0] == ((uint16) 'a') || this.characterArray[0] == ((uint16) 'b') || this.characterArray[0] == ((uint16) 'g') || this.characterArray[0] == ((uint16) 'u')) {
                    this._characterWidth[index] = bounds.right - 1;
                } else if (this.characterArray[0] == ((uint16) 'o') || this.characterArray[0] == ((uint16) 'e')) {
                    this._characterWidth[index] = bounds.right - 2;
                } else if (this.characterArray[0] == ((uint16) 'm')) {
                    this._characterWidth[index] = bounds.right - 7;
                } else {
                    this._characterWidth[index] = bounds.right;
                }
            }
        } }
        this._characterWidth[0] = (fontSize >> 1) - 2;
        return this._characterWidth;
   }
};

TrueTypeFontUtil TrueTypeFontUtil_instance;

void TrueTypeFontUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TrueTypeFontUtil_instance = (TrueTypeFontUtil { }).jinit_TrueTypeFontUtil_0();
}

TrueTypeFontUtil TrueTypeFontUtil_getInstance()
{
        return (TrueTypeFontUtil_jclinit(), TrueTypeFontUtil_instance);
}


