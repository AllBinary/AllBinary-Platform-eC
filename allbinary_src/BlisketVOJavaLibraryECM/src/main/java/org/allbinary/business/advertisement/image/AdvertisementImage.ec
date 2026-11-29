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
// package org.allbinary.business.advertisement.image
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AdvertisementImageInterface"
import "TwoDimensionalConstraintInterface"

public class AdvertisementImage : JObject
{
public:
   JString imageFileName;
   JString imageUrl;
   JObject constraint;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AdvertisementImageInterface") || JObject::jimplements(jname);
   }
   AdvertisementImage jinit_AdvertisementImage_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual JString getFileName()
   {
        return this.imageFileName;
   }
   virtual JString getUrl()
   {
        return this.imageUrl;
   }
   virtual JObject getTwoDimensionalConstraint()
   {
        return this.constraint;
   }
};


void AdvertisementImage_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


