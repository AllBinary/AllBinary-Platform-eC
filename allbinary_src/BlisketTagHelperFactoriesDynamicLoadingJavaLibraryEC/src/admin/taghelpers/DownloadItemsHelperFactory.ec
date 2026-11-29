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
// package admin.taghelpers
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TagHelperFactoryInterface"
import "HelperFactory"
import "HashMap"
import "PageContext"
import "LicensingException"

public class DownloadItemsHelperFactory : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TagHelperFactoryInterface") || JObject::jimplements(jname);
   }
   DownloadItemsHelperFactory jinit_DownloadItemsHelperFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual JObject getInstance2(HashMap hashMap, PageContext pageContext)
   {
        return HelperFactory_getInstance4((DownloadItemsHelperFactory_jclinit(), DownloadItemsHelperFactory_FACTORYNAME), (DownloadItemsHelperFactory_jclinit(), DownloadItemsHelperFactory_CLASSNAME), hashMap, pageContext);
   }
};

JString DownloadItemsHelperFactory_CLASSNAME;
JString DownloadItemsHelperFactory_FACTORYNAME;

void DownloadItemsHelperFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DownloadItemsHelperFactory_CLASSNAME = JR_lit("admin.taghelpers.DownloadItemsHelper");
   
   DownloadItemsHelperFactory_FACTORYNAME = JR_lit("DownloadItemsHelperFactory");
}


