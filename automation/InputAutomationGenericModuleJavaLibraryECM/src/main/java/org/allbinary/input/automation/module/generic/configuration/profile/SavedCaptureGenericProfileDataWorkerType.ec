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
// package org.allbinary.input.automation.module.generic.configuration.profile
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GenericProfileDataWorkerType"
import "InputImageType"

public class SavedCaptureGenericProfileDataWorkerType : GenericProfileDataWorkerType
{
public:
   JString path;
   int lastFrame;
   SavedCaptureGenericProfileDataWorkerType jinit_SavedCaptureGenericProfileDataWorkerType_3(JString name, JString path, int lastFrame)
   {
      {
        jinit_GenericProfileDataWorkerType_1(name);
        this.setPath(path);
        this.setLastFrame(lastFrame);
      }
      return this;
   }
   virtual JString getPath()
   {
        return this.path;
   }
   virtual void setPath(JString path)
   {
        this.path = path;
   }
   virtual int getLastFrame()
   {
        return this.lastFrame;
   }
   virtual void setLastFrame(int lastFrame)
   {
        this.lastFrame = lastFrame;
   }
};

SavedCaptureGenericProfileDataWorkerType SavedCaptureGenericProfileDataWorkerType_SAVED_CAPTURE;

void SavedCaptureGenericProfileDataWorkerType_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SavedCaptureGenericProfileDataWorkerType_SAVED_CAPTURE = (SavedCaptureGenericProfileDataWorkerType { }).jinit_SavedCaptureGenericProfileDataWorkerType_3(JR_concat(JR_ofString(JR_lit("Saved ")), JR_ofString((InputImageType_jclinit(), InputImageType_CAPTURE).getName())), JR_lit("c:\\share\\captures\\2\\"), 100);
}


