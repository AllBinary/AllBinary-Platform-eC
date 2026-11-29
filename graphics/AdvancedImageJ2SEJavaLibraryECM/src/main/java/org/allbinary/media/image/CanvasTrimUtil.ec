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
// package org.allbinary.media.image
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "StringUtil"
import "BufferedImage"
import "ImageProcessorInput"
import "ImageProcessedVisitor"
import "IOException"

public class CanvasTrimUtil : JObject
{
public:
   LogUtil logUtil;
   StringUtil stringUtil;

   void jfields_CanvasTrimUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.stringUtil = StringUtil_getInstance();
   }

   CanvasTrimUtil jinit_CanvasTrimUtil_0()
   {
      jinit_JObject_0();
      jfields_CanvasTrimUtil();
      return this;
   }
   virtual void process(ImageProcessorInput imageProcessorInput, int cutCanvasFromLeftReduction, int cutCanvasFromTopReduction, int cutCanvasFromRightReduction, int cutCanvasFromBottomReduction, JObject visitor)
   {
        BufferedImage * bufferedImageArray;
        BufferedImage * subBufferedImageArray;
        int size;
        BufferedImage bufferedImage;
        bufferedImageArray = imageProcessorInput.getBufferedImageArray();
        subBufferedImageArray = ((BufferedImage *) JR_newArray(sizeof(BufferedImage), JR_len(bufferedImageArray)));
        size = JR_len(bufferedImageArray);
        bufferedImage = null;
        { int index; for (index = 0; index < size; index++) {
            bufferedImage = bufferedImageArray[index];
            subBufferedImageArray[index] = bufferedImage.getSubimage(cutCanvasFromLeftReduction, cutCanvasFromTopReduction, bufferedImage.getWidth() - cutCanvasFromLeftReduction - cutCanvasFromRightReduction, bufferedImage.getHeight() - cutCanvasFromTopReduction - cutCanvasFromBottomReduction);
            ((void (*)(void *, void *, void *, int))JR_method(visitor, "visit"))(visitor, subBufferedImageArray[index], this.stringUtil.EMPTY_STRING, index);
        } }
   }
};

CanvasTrimUtil CanvasTrimUtil_instance;

void CanvasTrimUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CanvasTrimUtil_instance = (CanvasTrimUtil { }).jinit_CanvasTrimUtil_0();
}

CanvasTrimUtil CanvasTrimUtil_getInstance()
{
        return (CanvasTrimUtil_jclinit(), CanvasTrimUtil_instance);
}


