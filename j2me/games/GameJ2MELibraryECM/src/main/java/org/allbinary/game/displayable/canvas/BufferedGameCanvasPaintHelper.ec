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
// package org.allbinary.game.displayable.canvas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ProcessPaintable"
import "NullCanvas"
import "Canvas"
import "Image"
import "NullImage"
import "CircularIndexUtil"
import "AllBinaryGameCanvas"
import "MyCanvas"
import "Anchor"
import "Graphics"

public class BufferedGameCanvasPaintHelper : ProcessPaintable
{
public:
   Canvas gameCanvas;
   Image * offScreenImage;
   Image previousImage;
   CircularIndexUtil circularIndexUtil;
   CircularIndexUtil drawCircularIndexUtil;
   int anchor;

   void jfields_BufferedGameCanvasPaintHelper()
   {
    this.gameCanvas = (NullCanvas_jclinit(), NullCanvas_NULL_CANVAS);
    this.offScreenImage = ((Image *) JR_newArray(sizeof(Image), BufferedGameCanvasPaintHelper_MAX_IMAGES));
    this.previousImage = (NullImage_jclinit(), NullImage_NULL_IMAGE);
    this.circularIndexUtil = CircularIndexUtil_createInstance(BufferedGameCanvasPaintHelper_MAX_IMAGES);
    this.drawCircularIndexUtil = CircularIndexUtil_createInstanceAt(BufferedGameCanvasPaintHelper_MAX_IMAGES - 1, BufferedGameCanvasPaintHelper_MAX_IMAGES);
    this.anchor = (Anchor_jclinit(), Anchor_TOP_LEFT);
   }
   BufferedGameCanvasPaintHelper jinit_BufferedGameCanvasPaintHelper_1(AllBinaryGameCanvas gameCanvas)
   {
      jinit_ProcessPaintable_0();
      jfields_BufferedGameCanvasPaintHelper();
      {
        JR_throw((Exception { }).jinit_Exception_1(JR_lit("No Longer Used")));
      }
      return this;
   }
   virtual void process()
   {
      Image jtemp1;
        MyCanvas myCanvas;
        myCanvas = (((MyCanvas)(this.gameCanvas)));
        jtemp1 = this.offScreenImage[JR_index((void *)(this.offScreenImage), this.circularIndexUtil.getIndex())];
        myCanvas.draw(jtemp1.getGraphics_0());
        this.circularIndexUtil.next();
        this.drawCircularIndexUtil.next();
   }
   virtual void paint(Graphics graphics)
   {
        this.previousImage = this.offScreenImage[JR_index((void *)(this.offScreenImage), this.drawCircularIndexUtil.getIndex())];
        graphics.drawImage_4_Imageintintint(this.previousImage, 0, 0, this.anchor);
   }
};

int BufferedGameCanvasPaintHelper_MAX_IMAGES = 4;

void BufferedGameCanvasPaintHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


