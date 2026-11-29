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
// package org.allbinary.input.automation.module.generic
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayList"
import "GenericProfileDataWorkerType"
import "SavedCaptureImagesWorker"
import "SavedCaptureGenericProfileDataWorkerType"
import "ScreenCaptureImagesWorker"
import "CaptureWorkerInterface"
import "GenericProfile"

public class GenericProfileCaptureWorkerFactory : JObject
{
public:
   GenericProfileCaptureWorkerFactory jinit_GenericProfileCaptureWorkerFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void GenericProfileCaptureWorkerFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JObject GenericProfileCaptureWorkerFactory_getInstance1(GenericProfile genericProfile)
{
        BasicArrayList vector;
        int size;
        vector = genericProfile.getGenericProfileDataWorkerTypeVector();
        size = vector.size();
        { int index; for (index = 0; index < size; index++) {
            GenericProfileDataWorkerType genericProfileDataWorkerType;
            genericProfileDataWorkerType = ((GenericProfileDataWorkerType)(vector.get_(index)));
            if (genericProfileDataWorkerType == (GenericProfileDataWorkerType_jclinit(), GenericProfileDataWorkerType_SCREEN_CAPTURE)) {
                return (ScreenCaptureImagesWorker { }).jinit_ScreenCaptureImagesWorker_0();
            } else if (genericProfileDataWorkerType == (GenericProfileDataWorkerType_jclinit(), GenericProfileDataWorkerType_SAVED_CAPTURE)) {
                return (SavedCaptureImagesWorker { }).jinit_SavedCaptureImagesWorker_1(((SavedCaptureGenericProfileDataWorkerType)(genericProfileDataWorkerType)));
            }
        } }
        JR_throw((Exception { }).jinit_Exception_1(JR_lit("No CaptureWorkerInterface specified in GenericProfile")));
}


