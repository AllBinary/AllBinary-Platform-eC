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
// package org.allbinary.input.media.image
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "InputImageType"
import "MotionRectanglesImageInputOutput"
import "ComparisonImageInputOutput"
import "CapturedImageInputOutput"
import "ImageIOInterface"

public class InputImageIOInterfaceFactory : JObject
{
public:
   InputImageIOInterfaceFactory jinit_InputImageIOInterfaceFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void InputImageIOInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JObject InputImageIOInterfaceFactory_getInstance1(InputImageType imageType)
{
        if (imageType == (InputImageType_jclinit(), InputImageType_CAPTURE)) {
            return (CapturedImageInputOutput { }).jinit_CapturedImageInputOutput_0();
        } else if (imageType == (InputImageType_jclinit(), InputImageType_COMPARISON)) {
            return (ComparisonImageInputOutput { }).jinit_ComparisonImageInputOutput_0();
        } else if (imageType == (InputImageType_jclinit(), InputImageType_MOTION)) {
            return (MotionRectanglesImageInputOutput { }).jinit_MotionRectanglesImageInputOutput_0();
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("No ImageIOInterface for: ")), JR_ofString(imageType.toString()))));
        }
}


