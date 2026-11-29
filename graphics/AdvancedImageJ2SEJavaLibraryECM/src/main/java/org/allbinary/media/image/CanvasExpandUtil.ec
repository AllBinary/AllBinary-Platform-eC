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
import "ImageUtil"
import "BufferedImage"
import "ImageProcessorInput"
import "ImageProcessedVisitor"

public class CanvasExpandUtil : JObject
{
public:
   LogUtil logUtil;
   StringUtil stringUtil;

   void jfields_CanvasExpandUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.stringUtil = StringUtil_getInstance();
   }

   CanvasExpandUtil jinit_CanvasExpandUtil_0()
   {
      jinit_JObject_0();
      jfields_CanvasExpandUtil();
      return this;
   }
   virtual void process(ImageProcessorInput imageProcessorInput, int increaseX, int increaseY, JObject visitor)
   {
        ImageUtil imageUtil;
        BufferedImage * bufferedImageArray;
        BufferedImage * subBufferedImageArray;
        int size;
        BufferedImage bufferedImage;
        imageUtil = ImageUtil_getInstance();
        bufferedImageArray = imageProcessorInput.getBufferedImageArray();
        subBufferedImageArray = ((BufferedImage *) JR_newArray(sizeof(BufferedImage), JR_len(bufferedImageArray)));
        size = JR_len(bufferedImageArray);
        bufferedImage = null;
        { int index; for (index = 0; index < size; index++) {
            bufferedImage = bufferedImageArray[index];
            subBufferedImageArray[index] = imageUtil.createBufferedImage_4(bufferedImage, bufferedImage.getWidth() + increaseX, bufferedImage.getHeight() + increaseY, false);
            ((void (*)(void *, void *, void *, int))JR_method(visitor, "visit"))(visitor, subBufferedImageArray[index], this.stringUtil.EMPTY_STRING, index);
        } }
   }
};

CanvasExpandUtil CanvasExpandUtil_instance;

void CanvasExpandUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CanvasExpandUtil_instance = (CanvasExpandUtil { }).jinit_CanvasExpandUtil_0();
}

CanvasExpandUtil CanvasExpandUtil_getInstance()
{
        return (CanvasExpandUtil_jclinit(), CanvasExpandUtil_instance);
}


