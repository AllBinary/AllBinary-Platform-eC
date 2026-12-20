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
import "PreResourceImageUtil"
import "OpenGLESImage"
import "AvianUtil"
import "CanvasStrings"
import "OpenGLCapabilities"
import "Image"
import "ResourceUtil"
import "CommonStrings"
import "PreLogUtil"
import "GL10"
import "BasicColor"
import "BasicColorFactory"
import "ImageLoader"
import "EclipseImageData"
import "PaletteData"
import "CommonSeps"
import "SWT"
import "Graphics"
import "Rectangle"
import "PointFactory"

//TTF
public class TrueTypeFontUtil : TrueTypeFontUtilBase
{
public:
   PreResourceImageUtil preResourceImageUtil;
   float * widthFloatArray;
   OpenGLESImage fontImage;
   float widthScale;

   void jfields_TrueTypeFontUtil()
   {
    this.preResourceImageUtil = PreResourceImageUtil_getInstance();
    this.fontImage = (OpenGLESImage_jclinit(), OpenGLESImage_NULL_OPENGL_IMAGE);
   }
   TrueTypeFontUtil jinit_TrueTypeFontUtil_0()
   {
      {
        jinit_TrueTypeFontUtilBase_1(2);
        jfields_TrueTypeFontUtil();
        if (AvianUtil_isAvian()) {
            this.widthFloatArray = ((float *) JR_arrayOfDouble(sizeof(float), 111, 1504.0f, 967.0f, 527.0f, 961.0f, 957.0f, 1087.0f, 920.0f, 954.0f, 973.0f, 961.0f, 955.0f, 1296.0f, 1013.0f, 1106.0f, 1167.0f, 815.0f, 815.0f, 1216.0f, 1110.0f, 170.0f, 520.0f, 1056.0f, 815.0f, 1448.0f, 1142.0f, 1345.0f, 927.0f, 1345.0f, 1030.0f, 920.0f, 1096.0f, 1119.0f, 1219.0f, 1841.0f, 1166.0f, 1147.0f, 1005.0f, 879.0f, 965.0f, 792.0f, 964.0f, 927.0f, 753.0f, 1034.0f, 916.0f, 196.0f, 469.0f, 877.0f, 166.0f, 1563.0f, 916.0f, 1007.0f, 965.0f, 964.0f, 631.0f, 777.0f, 649.0f, 917.0f, 1026.0f, 1548.0f, 993.0f, 1028.0f, 795.0f, 241.0f, 798.0f, 241.0f, 905.0f, 1477.0f, 393.0f, 961.0f, 961.0f, 961.0f, 961.0f, 555.0f, 1029.0f, 1010.0f, 1378.0f, 952.0f, 952.0f, 952.0f, 952.0f, 463.0f, 463.0f, 926.0f, 961.0f, 491.0f, 930.0f, 457.0f, 457.0f, 644.0f, 643.0f, 326.0f, 186.0f, 1219.0f, 241.0f, 1599.0f, 961.0f, 302.0f, 711.0f, 961.0f, 961.0f, 710.0f, 141.0f, 1504.0f, 1504.0f, 1504.0f, 1504.0f, 1504.0f, 1504.0f, 1504.0f, 1504.0f));
        } else {
            this.widthFloatArray = ((float *) JR_arrayOfDouble(sizeof(float), 99, 1504.0f, 967.0f, 527.0f, 961.0f, 957.0f, 1087.0f, 920.0f, 954.0f, 973.0f, 961.0f, 955.0f, 1296.0f, 1013.0f, 1106.0f, 1167.0f, 815.0f, 815.0f, 1216.0f, 1110.0f, 170.0f, 520.0f, 1056.0f, 815.0f, 1448.0f, 1142.0f, 1345.0f, 927.0f, 1345.0f, 1030.0f, 920.0f, 1096.0f, 1119.0f, 1219.0f, 1841.0f, 1166.0f, 1147.0f, 1005.0f, 879.0f, 965.0f, 792.0f, 964.0f, 927.0f, 753.0f, 1034.0f, 916.0f, 196.0f, 469.0f, 877.0f, 166.0f, 1563.0f, 916.0f, 1007.0f, 965.0f, 964.0f, 631.0f, 777.0f, 649.0f, 917.0f, 1026.0f, 1548.0f, 993.0f, 1028.0f, 795.0f, 241.0f, 798.0f, 241.0f, 905.0f, 1477.0f, 393.0f, 961.0f, 555.0f, 1029.0f, 1010.0f, 1378.0f, 952.0f, 463.0f, 463.0f, 926.0f, 961.0f, 491.0f, 930.0f, 457.0f, 457.0f, 644.0f, 643.0f, 326.0f, 186.0f, 1219.0f, 241.0f, 1599.0f, 961.0f, 302.0f, 711.0f, 961.0f, 961.0f, 710.0f, 141.0f, 1504.0f, 1504.0f));
        }
        this.widthScale = ((this.scale == 2) ? 1.2f : 1.0f);
      }
      return this;
   }
   virtual Image getFontBitmapGL(JObject gl, JString filename, int cellSize, BasicColor basicColor)
   {
      ResourceUtil jtemp1;
      ResourceUtil jtemp2;
      ResourceUtil jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            if (this.fontImage == (OpenGLESImage_jclinit(), OpenGLESImage_NULL_OPENGL_IMAGE)) {
                CanvasStrings canvasStrings;
                OpenGLCapabilities openGLCapabilities;
                canvasStrings = CanvasStrings_getInstance();
                openGLCapabilities = OpenGLCapabilities_getInstance();
                if (openGLCapabilities.isTextureSizeValid(1024) && this.scale == 2) {
                    JString FONT_ATLAS_1024;
                    Image image;
                    FONT_ATLAS_1024 = JR_lit("/font_1024.png");
                    jtemp3 = ResourceUtil_getInstance();
                    image = Image_createImageFromInputStream_1_InputStream(jtemp3.getResourceAsStream(FONT_ATLAS_1024));
                    image.setName_1_String(canvasStrings.FONT_ATLAS);
                    this.fontImage = ((OpenGLESImage)(this.preResourceImageUtil.encapsulate(image)));
                } else if (openGLCapabilities.isTextureSizeValid(512)) {
                    JString FONT_ATLAS_512;
                    Image image;
                    FONT_ATLAS_512 = JR_lit("/font_512.png");
                    jtemp2 = ResourceUtil_getInstance();
                    image = Image_createImageFromInputStream_1_InputStream(jtemp2.getResourceAsStream(FONT_ATLAS_512));
                    image.setName_1_String(canvasStrings.FONT_ATLAS);
                    this.fontImage = ((OpenGLESImage)(this.preResourceImageUtil.encapsulate(image)));
                } else {
                    JString FONT_ATLAS_512;
                    Image image;
                    FONT_ATLAS_512 = JR_lit("/font_512.png");
                    jtemp1 = ResourceUtil_getInstance();
                    image = Image_createImageFromInputStream_1_InputStream(jtemp1.getResourceAsStream(FONT_ATLAS_512));
                    image.setName_1_String(canvasStrings.FONT_ATLAS);
                    this.fontImage = ((OpenGLESImage)(this.preResourceImageUtil.encapsulate(image)));
                }
                { Image jreturnValue = this.fontImage; JR_pop(&jtry1); return jreturnValue; }
            } else {
                { Image jreturnValue = this.fontImage; JR_pop(&jtry1); return jreturnValue; }
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            PreLogUtil_putOE(commonStrings.EXCEPTION, this, commonStrings.EXCEPTION, e);
            JR_throw((RuntimeException { }).jinit_RuntimeException_0());
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void saveFontAtlasAsFile()
   {
      BasicColorFactory jtemp4;
      CommonSeps jtemp5;
      CanvasStrings jtemp6;
        Image image;
        ImageLoader imageLoader;
        int width;
        int height;
        int * pixels;
        EclipseImageData imageData;
        jtemp4 = BasicColorFactory_getInstance();
        image = this.getFontBitmap(null, this.cellSize, jtemp4.WHITE);
        imageLoader = (ImageLoader { }).jinit_ImageLoader_0();
        width = image.getWidth_0();
        height = image.getHeight_0();
        pixels = ((int *) JR_newArray(sizeof(int), width * height));
        image.getRGB_7_intAintintintintintint((void *)(pixels), 0, width, 0, 0, width, height);
        imageData = (EclipseImageData { }).jinit_EclipseImageData_4(width, height, 32, (PaletteData { }).jinit_PaletteData_3(0xFF0000, 0xFF00, 0xFF));
        { int index; for (index = 0; index < JR_len(pixels); index++) {
            pixels[JR_index((void *)(pixels), index)] &= 0xFFFFFF;
        } }
        { int row; for (row = 0; row < height; row++) {
            imageData.setPixels_5_intintintintAint(0, row, width, (void *)(pixels), row * width);
        } }
        imageData.transparentPixel = imageData.getPixel(0, 0);
        imageLoader.data = ((EclipseImageData *) JR_arrayOfRef(1, imageData));
        jtemp5 = CommonSeps_getInstance();
        jtemp6 = CanvasStrings_getInstance();
        imageLoader.save_2_Stringint(JR_concat(JR_ofString(jtemp5.PERIOD), JR_ofString(jtemp6.FONT_ATLAS)), (SWT_jclinit(), SWT_IMAGE_PNG));
   }
   virtual Image getFontBitmap(JString filename, int cellSize, BasicColor basicColor)
   {
      PointFactory jtemp7;
      GPoint jtemp8;
      GPoint jtemp9;
        int cellsPerRow2;
        int cellsPerRow3;
        int cellsPerRow4;
        int cellsPerRow5;
        int cellsPerRow6;
        int cellsPerRow7;
        Image image;
        Graphics graphics;
        int biggestHeight;
        Rectangle bounds;
        int x;
        int y;
        cellsPerRow2 = this.CELLS_PER_ROW * 2;
        cellsPerRow3 = this.CELLS_PER_ROW * 3;
        cellsPerRow4 = this.CELLS_PER_ROW * 4;
        cellsPerRow5 = this.CELLS_PER_ROW * 5;
        cellsPerRow6 = this.CELLS_PER_ROW * 6;
        cellsPerRow7 = this.CELLS_PER_ROW * 7;
        image = Image_createImageWH_2_intint(this.textureSize, this.textureSize);
        graphics = image.getGraphics_0();
        graphics.setColor_1_int(basicColor.intValue());
        biggestHeight = 0;
        jtemp7 = PointFactory_getInstance();
        bounds = (Rectangle { }).jinit_Rectangle_3(jtemp7.createXY(0, 0), cellSize, cellSize);
        x = 0;
        y = 0;
        { int index; for (index = 0; index < this.size; index++) {
            this.characterArray[JR_index((void *)(this.characterArray), 0)] = this.pattern.charAt(index);
            this._characterWidth[JR_index((void *)(this._characterWidth), index)] = bounds.getMaxX();
            jtemp8 = bounds.getPoint();
            if (bounds.getMaxY() - jtemp8.getX() > biggestHeight) {
                jtemp9 = bounds.getPoint();
            biggestHeight = bounds.getMaxY() - jtemp9.getX();
            }
            x = (index % this.CELLS_PER_ROW) * cellSize;
            x += (cellSize >> 1);
            x -= (this._characterWidth[JR_index((void *)(this._characterWidth), index)] >> 1);
            y = -(cellSize >> 1);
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
            graphics.drawChar_4_charintintint(this.characterArray[JR_index((void *)(this.characterArray), 0)], x, y, 0);
        } }
        return image;
   }
   virtual int * getFontWidths(JString filename, int fontSize)
   {
        CommonStrings commonStrings;
        commonStrings = CommonStrings_getInstance();
        { int index; for (index = 0; index < this.size; index++) {
            this.characterArray[JR_index((void *)(this.characterArray), 0)] = this.pattern.charAt(index);
            if (this.characterArray[JR_index((void *)(this.characterArray), 0)] == ((uint16) ' ')) {
                this._characterWidth[JR_index((void *)(this._characterWidth), index)] = (fontSize / 4);
            } else {
                int shortPatternIndex;
                int w;
                shortPatternIndex = this.shortPattern.indexOfChar_1(this.characterArray[JR_index((void *)(this.characterArray), 0)]);
                w = ((int) (this.widthFloatArray[JR_index((void *)(this.widthFloatArray), shortPatternIndex)] / 75.0f)) + 19;
                this._characterWidth[JR_index((void *)(this._characterWidth), index)] = w;
                if (this.characterArray[JR_index((void *)(this.characterArray), 0)] == ((uint16) '.') || this.characterArray[JR_index((void *)(this.characterArray), 0)] == ((uint16) '1')) {
                    this._characterWidth[JR_index((void *)(this._characterWidth), index)] += 4;
                }
                if (this.characterArray[JR_index((void *)(this.characterArray), 0)] >= ((uint16) 'a') && this.characterArray[JR_index((void *)(this.characterArray), 0)] < ((uint16) 'k')) {
                    this._characterWidth[JR_index((void *)(this._characterWidth), index)] -= 2;
                }
                if (this.characterArray[JR_index((void *)(this.characterArray), 0)] >= ((uint16) 'k') && this.characterArray[JR_index((void *)(this.characterArray), 0)] < ((uint16) 'v')) {
                    this._characterWidth[JR_index((void *)(this._characterWidth), index)] -= 4;
                }
                if (this.characterArray[JR_index((void *)(this.characterArray), 0)] >= ((uint16) 'v') && this.characterArray[JR_index((void *)(this.characterArray), 0)] < ((uint16) 'z')) {
                    this._characterWidth[JR_index((void *)(this._characterWidth), index)] -= 8;
                }
                if (this.characterArray[JR_index((void *)(this.characterArray), 0)] == ((uint16) 'D')) {
                    this._characterWidth[JR_index((void *)(this._characterWidth), index)] -= 4;
                }
                if (this.characterArray[JR_index((void *)(this.characterArray), 0)] >= ((uint16) 'A') && this.characterArray[JR_index((void *)(this.characterArray), 0)] <= ((uint16) 'Z')) {
                    this._characterWidth[JR_index((void *)(this._characterWidth), index)] -= 2;
                }
            }
            this._characterWidth[JR_index((void *)(this._characterWidth), index)] = ((int) (this._characterWidth[JR_index((void *)(this._characterWidth), index)] * this.widthScale));
        } }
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


