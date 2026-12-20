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
// package org.allbinary
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CommonStrings"
import "SwtMutableImage"
import "EclipseResource"
import "Image"

public class DisposalUtil : JObject
{
public:
   CommonStrings commonStrings;

   void jfields_DisposalUtil()
   {
    this.commonStrings = CommonStrings_getInstance();
   }

   DisposalUtil jinit_DisposalUtil_0()
   {
      jinit_JObject_0();
      jfields_DisposalUtil();
      return this;
   }
   virtual void disposeImage(Image image)
   {
        if (image == null) {
            return;
        }
        if (image.isMutable_0()) {
            SwtMutableImage mutableImage;
            mutableImage = ((SwtMutableImage)(image));
            this.disposeResource(((EclipseResource)(mutableImage.getImage_0())));
        } else {
        }
   }
   virtual void disposeResource(EclipseResource resource)
   {
        if (!resource.isDisposed()) {
            JR_println(JR_ofString(this.commonStrings.CLOSE));
            resource.dispose();
        }
   }
};

DisposalUtil DisposalUtil_instance;

void DisposalUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DisposalUtil_instance = (DisposalUtil { }).jinit_DisposalUtil_0();
}

DisposalUtil DisposalUtil_getInstance()
{
        return (DisposalUtil_jclinit(), DisposalUtil_instance);
}


