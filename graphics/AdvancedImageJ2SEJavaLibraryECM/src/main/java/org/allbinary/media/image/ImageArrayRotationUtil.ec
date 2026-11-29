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
import "CommonStrings"
import "BufferedImage"
import "ImageJ2SERotationUtil"
import "ImageProcessorInput"
import "ImageProcessedVisitor"
import "IOException"

public class ImageArrayRotationUtil : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JString TOTAL_ANGLE;

   void jfields_ImageArrayRotationUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.TOTAL_ANGLE = JR_lit("totalAngle: ");
   }

   ImageArrayRotationUtil jinit_ImageArrayRotationUtil_0()
   {
      jinit_JObject_0();
      jfields_ImageArrayRotationUtil();
      return this;
   }
   virtual void process(ImageProcessorInput imageProcessorInput, JString input, JObject visitor)
   {
      ImageJ2SERotationUtil jtemp1;
        Integer totalAngle;
        BufferedImage generatedBufferedImage;
        BufferedImage * bufferedImageArray;
        totalAngle = null;
        if (input == this.commonStrings.UP) {
            totalAngle = Integer_valueOf_1(-90);
        } else if (input == this.commonStrings.DOWN) {
            totalAngle = Integer_valueOf_1(90);
        } else {
            totalAngle = Integer_valueOfString(input);
        }
        generatedBufferedImage = null;
        bufferedImageArray = imageProcessorInput.getBufferedImageArray();
        { int index; for (index = 0; index < JR_len(bufferedImageArray); index++) {
            this.logUtil.putF(JR_concat(JR_ofString(this.TOTAL_ANGLE), JR_ofObject(totalAngle)), this, this.commonStrings.RUN);
            jtemp1 = ImageJ2SERotationUtil_getInstance();
            generatedBufferedImage = jtemp1.getRotatedImage(bufferedImageArray[index], totalAngle.intValue());
            ((void (*)(void *, void *, void *, int))JR_method(visitor, "visit"))(visitor, generatedBufferedImage, input, index);
        } }
   }
};

ImageArrayRotationUtil ImageArrayRotationUtil_instance;

void ImageArrayRotationUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ImageArrayRotationUtil_instance = (ImageArrayRotationUtil { }).jinit_ImageArrayRotationUtil_0();
}

ImageArrayRotationUtil ImageArrayRotationUtil_getInstance()
{
        return (ImageArrayRotationUtil_jclinit(), ImageArrayRotationUtil_instance);
}


