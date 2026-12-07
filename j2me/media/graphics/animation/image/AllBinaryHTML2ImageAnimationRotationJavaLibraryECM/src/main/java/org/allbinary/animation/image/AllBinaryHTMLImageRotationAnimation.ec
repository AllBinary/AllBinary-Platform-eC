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
// package org.allbinary.animation.image
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ImageBaseRotationAnimation"
import "ImageRotationUtil"
import "ImageModifierUtil"
import "Image"
import "Canvas"
import "AlphaBaseProcessor"
import "ImageCopyUtil"
import "AngleInfo"
import "AnimationBehavior"
import "PlaynMutableImage"
import "ImageImpl"
import "PlayN"
import "HtmlGraphics"
import "HtmlImage"
import "BasicColor"
import "AlphaProcessor"
import "Graphics"

public class AllBinaryHTMLImageRotationAnimation : ImageBaseRotationAnimation
{
public:
   ImageRotationUtil imageRotationUtil;
   ImageModifierUtil imageModifierUtil;
   Image originalImage;
   Image * twoImages;
   Canvas * canvasSurfaceArray;
   Image imageToShow;
   int bufferedImageIndex;
   AlphaBaseProcessor alphaProcessor;

   void jfields_AllBinaryHTMLImageRotationAnimation()
   {
    this.imageRotationUtil = ImageRotationUtil_getInstance();
    this.imageModifierUtil = ImageModifierUtil_getInstanceOrCreate();
    this.twoImages = ((Image *) JR_newArray(sizeof(Image), 2));
    this.canvasSurfaceArray = ((Canvas *) JR_newArray(sizeof(Canvas), 2));
    this.alphaProcessor = AlphaBaseProcessor_getInstance();
   }
   AllBinaryHTMLImageRotationAnimation jinit_AllBinaryHTMLImageRotationAnimation_5(Image originalImage, Image image, AngleInfo angleInfo, short totalAngle, AnimationBehavior animationBehavior)
   {
      ImageCopyUtil jtemp1;
      {
        jinit_ImageBaseRotationAnimation_4(image, angleInfo, totalAngle, animationBehavior);
        jfields_AllBinaryHTMLImageRotationAnimation();
        this.originalImage = originalImage;
        this.imageToShow = image;
        this.twoImages[0] = image;
        jtemp1 = ImageCopyUtil_getInstance();
        this.twoImages[1] = jtemp1.createImage(image);
        this.canvasSurfaceArray[0] = this.getCanvasSurface(this.twoImages[0]);
        this.canvasSurfaceArray[1] = this.getCanvasSurface(this.twoImages[1]);
      }
      return this;
   }
   virtual Canvas getCanvasSurface(Image image)
   {
        PlaynMutableImage htmlImage;
        ImageImpl canvasImage;
        PlayN playN;
        HtmlGraphics htmlGraphics;
        Canvas canvas;
        htmlImage = ((PlaynMutableImage)(image));
        canvasImage = ((ImageImpl)(htmlImage.getImage()));
        playN = PlayN_getInstance();
        htmlGraphics = ((HtmlGraphics)(playN.graphics()));
        canvas = htmlGraphics.get_(((HtmlImage)(canvasImage)));
        canvas.translate(this.originalImage.getWidth() / 2, this.originalImage.getHeight() / 2);
        return canvas;
   }
   virtual void setBasicColorP(BasicColor basicColor)
   {
      BasicColor jtemp2;
        bool changed;
        changed = false;
        jtemp2 = this.getBasicColorP();
        if (this.getBasicColorP() == null || jtemp2.intValue() != basicColor.intValue()) {
            changed = true;
        }
        ImageBaseRotationAnimation::setBasicColorP(basicColor);
        if (changed) {
            this.updateImage();
        }
   }
   virtual void setAlpha(int alpha)
   {
        bool changed;
        changed = false;
        if (this.alphaP != alpha) {
            changed = true;
        }
        ImageBaseRotationAnimation::setAlpha(alpha);
        if (changed) {
            this.alphaProcessor = AlphaProcessor_getInstance();
            this.updateImage();
        }
   }
   virtual void nextRotation()
   {
        ImageBaseRotationAnimation::nextRotation();
        this.updateImage();
   }
   virtual void previousRotation()
   {
        ImageBaseRotationAnimation::previousRotation();
        this.updateImage();
   }
   void updateImage()
   {
        Canvas canvasSurface;
        canvasSurface = this.canvasSurfaceArray[this.bufferedImageIndex];
        canvasSurface.save();
        this.imageRotationUtil.rotateImageCanvasSurfaceClear_4_ImageImageCanvasint(this.originalImage, this.twoImages[this.bufferedImageIndex], canvasSurface, ((int) this.angleInfo.getAngle()) + 90);
        this.alphaProcessor.setAlpha(this.imageModifierUtil, this.originalImage, this.twoImages[this.bufferedImageIndex], this.alphaP);
        this.imageRotationUtil.drawImage_3_ImageImageCanvas(this.originalImage, this.imageToShow, canvasSurface);
        canvasSurface.restore();
        this.swap();
   }
   virtual void setFrame(int index)
   {
        ImageBaseRotationAnimation::setFrame(index);
        this.updateImage();
   }
   virtual void swap()
   {
        this.imageToShow = this.twoImages[this.bufferedImageIndex];
        if (this.bufferedImageIndex == 0) {
            this.bufferedImageIndex = 1;
        } else {
            this.bufferedImageIndex = 0;
        }
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        graphics.drawImage(this.imageToShow, x, y, this.anchor);
   }
};


void AllBinaryHTMLImageRotationAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


