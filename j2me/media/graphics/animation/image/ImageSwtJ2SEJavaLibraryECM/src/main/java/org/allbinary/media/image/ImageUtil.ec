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
// package org.allbinary.media.image
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "CommonSeps"
import "BareMain"
import "EclipseDisplay"
import "EclipseImage"
import "EclipseImageData"
import "StringMaker"
import "GC"
import "Transform"
import "SWT"
import "EclipseCanvas"
import "PaintListener"
import "EclipsePaintEvent"
import "Composite"
import "CommonLabels"

public class ImageUtil : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   CommonSeps commonSeps;
   JString IIOIMAGE_POOL_NAME;
   JString CREATE_BUFFERED_IMAGE;

   void jfields_ImageUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.commonSeps = CommonSeps_getInstance();
    this.IIOIMAGE_POOL_NAME = JR_lit("IIOIMAGE_POOL_NAME");
    this.CREATE_BUFFERED_IMAGE = JR_lit("createBufferedImage");
   }
   ImageUtil jinit_ImageUtil_0()
   {
      jinit_JObject_0();
      jfields_ImageUtil();
      {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
      }
      return this;
   }
   virtual EclipseImage create(int width, int height)
   {
        EclipseDisplay display;
        display = BareMain_shell.getDisplay();
        return (EclipseImage { }).jinit_EclipseImage_3_EclipseDeviceintint(display, width, height);
   }
   virtual EclipseImage * createBufferedImage(EclipseImage * bufferedImageArray, int percent, bool scale)
   {
        int size;
        EclipseImage * scaledBufferedImageArray;
        EclipseImage bufferedImage;
        EclipseImageData imageData;
        size = JR_len(bufferedImageArray);
        scaledBufferedImageArray = ((EclipseImage *) JR_newArray(sizeof(EclipseImage), size));
        bufferedImage = null;
        imageData = null;
        { int index; for (index = 0; index < size; index++) {
            int newWidth;
            int newHeight;
            bufferedImage = bufferedImageArray[JR_index((void *)(bufferedImageArray), index)];
            imageData = bufferedImage.getImageData();
            newWidth = (imageData.width * percent / 100);
            newHeight = (imageData.height * percent / 100);
            scaledBufferedImageArray[JR_index((void *)(scaledBufferedImageArray), index)] = this.createBufferedImage5(bufferedImage, newWidth, newHeight, scale);
        } }
        return scaledBufferedImageArray;
   }
   virtual EclipseImage * createBufferedImage2(EclipseImage * bufferedImageArray, float percent, bool scale)
   {
        int size;
        EclipseImage * scaledBufferedImageArray;
        EclipseImage bufferedImage;
        EclipseImageData imageData;
        size = JR_len(bufferedImageArray);
        scaledBufferedImageArray = ((EclipseImage *) JR_newArray(sizeof(EclipseImage), size));
        bufferedImage = null;
        imageData = null;
        { int index; for (index = 0; index < size; index++) {
            int newWidth;
            int newHeight;
            bufferedImage = bufferedImageArray[JR_index((void *)(bufferedImageArray), index)];
            imageData = bufferedImage.getImageData();
            newWidth = ((int) (((float) imageData.width) * percent));
            newHeight = ((int) (((float) imageData.height) * percent));
            scaledBufferedImageArray[JR_index((void *)(scaledBufferedImageArray), index)] = this.createBufferedImage5(bufferedImage, newWidth, newHeight, scale);
        } }
        return scaledBufferedImageArray;
   }
   virtual EclipseImage * createBufferedImage3(EclipseImage * bufferedImageArray, int width, int height, bool scale)
   {
        int size;
        EclipseImage * scaledBufferedImageArray;
        size = JR_len(bufferedImageArray);
        scaledBufferedImageArray = ((EclipseImage *) JR_newArray(sizeof(EclipseImage), size));
        { int index; for (index = 0; index < size; index++) {
            scaledBufferedImageArray[JR_index((void *)(scaledBufferedImageArray), index)] = this.createBufferedImage5(bufferedImageArray[JR_index((void *)(bufferedImageArray), index)], width, height, scale);
        } }
        return scaledBufferedImageArray;
   }
   virtual EclipseImage createBufferedImage4(EclipseImage bufferedImage, int newWidth, int newHeight)
   {
        return this.createBufferedImage5(bufferedImage, newWidth, newHeight, true);
   }
   virtual EclipseImage createBufferedImage5(EclipseImage bufferedImage, int newWidth, int newHeight, bool scale)
   {
        return this.createBufferedImage6(bufferedImage, newWidth, newHeight, scale, false);
   }
   virtual EclipseImage createBufferedImage6(EclipseImage bufferedImage, int newWidth, int newHeight, bool scale, bool allowTranslate)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
      StringMaker jtemp13;
      StringMaker jtemp14;
      StringMaker jtemp15;
      StringMaker jtemp16;
      StringMaker jtemp17;
      EclipseRectangle jtemp18;
      EclipseRectangle jtemp19;
        EclipseImageData imageData;
        float width;
        float height;
        float d_newWidth;
        float d_newHeight;
        float widthRatio;
        float heightRatio;
        float ratioX;
        float ratioY;
        float dx;
        float dy;
        EclipseImage newBufferedImage;
        GC gc;
        Transform affineTransform;
        imageData = bufferedImage.getImageData();
        width = ((float) imageData.width);
        height = ((float) imageData.height);
        d_newWidth = ((float) newWidth);
        d_newHeight = ((float) newHeight);
        widthRatio = d_newWidth / width;
        heightRatio = d_newHeight / height;
        ratioX = 1.0f;
        ratioY = 1.0f;
        if (scale) {
            ratioX = widthRatio;
            ratioY = heightRatio;
        }
        jtemp12 = (StringMaker { }).jinit_StringMaker_0();
        jtemp11 = jtemp12.appendfloat(width);
        jtemp10 = jtemp11.append(this.commonSeps.FORWARD_SLASH);
        jtemp9 = jtemp10.appendfloat(height);
        jtemp8 = jtemp9.append(this.commonSeps.COLON);
        jtemp7 = jtemp8.appendint(newWidth);
        jtemp6 = jtemp7.append(this.commonSeps.FORWARD_SLASH);
        jtemp5 = jtemp6.appendint(newHeight);
        jtemp4 = jtemp5.append(this.commonSeps.COLON);
        jtemp3 = jtemp4.appendfloat(widthRatio);
        jtemp2 = jtemp3.append(this.commonSeps.FORWARD_SLASH);
        jtemp1 = jtemp2.appendfloat(heightRatio);
        this.logUtil.putF(jtemp1.toString(), this, this.CREATE_BUFFERED_IMAGE);
        dx = 0.0f;
        dy = 0.0f;
        if (!scale && allowTranslate) {
            dx = (((float) newWidth) - width) / 2.0f;
            dy = (((float) newHeight) - height) / 2.0f;
            jtemp17 = (StringMaker { }).jinit_StringMaker_0();
            jtemp16 = jtemp17.append(JR_lit("Translate dx: "));
            jtemp15 = jtemp16.appendfloat(dx);
            jtemp14 = jtemp15.append(JR_lit(" dy: "));
            jtemp13 = jtemp14.appendfloat(dy);
            this.logUtil.putF(jtemp13.toString(), this, this.CREATE_BUFFERED_IMAGE);
        }
        newBufferedImage = (EclipseImage { }).jinit_EclipseImage_3_EclipseDeviceintint(BareMain_shell.getDisplay(), newWidth, newHeight);
        gc = (GC { }).jinit_GC_1(newBufferedImage);
        affineTransform = (Transform { }).jinit_Transform_1(gc.getDevice());
        affineTransform.scale(ratioX, ratioY);
        affineTransform.translate(dx, dy);
        gc.setTransform(affineTransform);
        gc.setAntialias((SWT_jclinit(), SWT_ON));
        gc.setInterpolation((SWT_jclinit(), SWT_HIGH));
        jtemp18 = bufferedImage.getBounds();
        jtemp19 = bufferedImage.getBounds();
        gc.drawImage_9(bufferedImage, 0, 0, jtemp18.width, jtemp19.height, 0, 0, newWidth, newHeight);
        gc.dispose();
        return newBufferedImage;
   }
   virtual EclipseCanvas drawTransformedImage(EclipseImage image, Composite parent, int dx, int dy, int width, int height)
   {
        EclipseCanvas imageCanvas;
        imageCanvas = (EclipseCanvas { }).jinit_EclipseCanvas_2(parent, (SWT_jclinit(), SWT_NONE));
        imageCanvas.addPaintListener(null /* Java anonymous class of PaintListener: not converted */);
        return imageCanvas;
   }
   virtual JString toString1(EclipseImage bufferedImage)
   {
        CommonLabels commonLabels;
        StringMaker stringBuffer;
        EclipseImageData imageData;
        commonLabels = CommonLabels_getInstance();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        imageData = bufferedImage.getImageData();
        stringBuffer.append(JR_lit(" org.eclipse.swt.graphics.Image: "));
        stringBuffer.append(commonLabels.WIDTH_LABEL);
        stringBuffer.appendint(imageData.width);
        stringBuffer.append(commonLabels.HEIGHT_LABEL);
        stringBuffer.appendint(imageData.height);
        stringBuffer.append(JR_lit(" Type: "));
        stringBuffer.appendint(imageData.type);
        return stringBuffer.toString();
   }
};

ImageUtil ImageUtil_instance;

void ImageUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ImageUtil_instance = (ImageUtil { }).jinit_ImageUtil_0();
}

ImageUtil ImageUtil_getInstance()
{
        return (ImageUtil_jclinit(), ImageUtil_instance);
}


