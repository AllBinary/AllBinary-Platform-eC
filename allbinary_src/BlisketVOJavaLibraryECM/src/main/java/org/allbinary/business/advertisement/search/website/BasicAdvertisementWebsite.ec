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
// package org.allbinary.business.advertisement.search.website
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AdvertisementWebsiteInterface"

public class BasicAdvertisementWebsite : JObject
{
public:
   JString websiteId;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AdvertisementWebsiteInterface") || JObject::jimplements(jname);
   }
   BasicAdvertisementWebsite jinit_BasicAdvertisementWebsite_1(JString websiteId)
   {
      jinit_JObject_0();
      {
        this.websiteId = websiteId;
      }
      return this;
   }
   virtual JString toString()
   {
        return this.websiteId;
   }
};


void BasicAdvertisementWebsite_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


