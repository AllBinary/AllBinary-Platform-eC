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
// package org.allbinary.input.automation.module.actions.script.condition.processors.output
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "ImageTypes"
import "BasicArrayList"
import "InputImageType"
import "InputImageIOInterfaceFactory"
import "ImageIOInterface"
import "ImageActionScriptOutputInterface"

public class ImageActionScriptOutputProcessor : JObject
{
public:
   LogUtil logUtil;

   void jfields_ImageActionScriptOutputProcessor()
   {
    this.logUtil = LogUtil_getInstance();
   }
   ImageActionScriptOutputProcessor jinit_ImageActionScriptOutputProcessor_0()
   {
      jinit_JObject_0();
      jfields_ImageActionScriptOutputProcessor();
      {
      }
      return this;
   }
};


void ImageActionScriptOutputProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

void ImageActionScriptOutputProcessor_process(JObject imageActionScriptOutputInterface, Long frame)
{
        LogUtil logUtil;
        CommonStrings commonStrings;
        ImageTypes imageTypes;
        BasicArrayList vector;
        int size;
        logUtil = LogUtil_getInstance();
        commonStrings = CommonStrings_getInstance();
        logUtil.putF(JR_concat(JR_ofString(JR_lit("Start - Processing at: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(imageActionScriptOutputInterface, "toString"))(imageActionScriptOutputInterface)))), JR_lit("ImageActionScriptOutputProcessor"), commonStrings.PROCESS);
        imageTypes = ((ImageTypes)((void * (*)(void *))JR_method(imageActionScriptOutputInterface, "getImageTypes"))(imageActionScriptOutputInterface));
        vector = imageTypes.getVector();
        size = vector.size();
        { int index; for (index = 0; index < size; index++) {
            InputImageType imageType;
            JObject imageIOInterface;
            imageType = ((InputImageType)(vector.get_(index)));
            imageIOInterface = InputImageIOInterfaceFactory_getInstance1(imageType);
            ((void (*)(void *, void *))JR_method(imageIOInterface, "save"))(imageIOInterface, frame);
        } }
}


