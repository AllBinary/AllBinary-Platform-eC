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

public class StoreFrontsHelperFactory : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TagHelperFactoryInterface") || JObject::jimplements(jname);
   }
   StoreFrontsHelperFactory jinit_StoreFrontsHelperFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual JObject getInstance2(HashMap hashMap, PageContext pageContext)
   {
        return HelperFactory_getInstance4((StoreFrontsHelperFactory_jclinit(), StoreFrontsHelperFactory_FACTORYNAME), (StoreFrontsHelperFactory_jclinit(), StoreFrontsHelperFactory_CLASSNAME), hashMap, pageContext);
   }
};

JString StoreFrontsHelperFactory_CLASSNAME;
JString StoreFrontsHelperFactory_FACTORYNAME;

void StoreFrontsHelperFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   StoreFrontsHelperFactory_CLASSNAME = JR_lit("admin.taghelpers.StoreFrontsHelper");
   
   StoreFrontsHelperFactory_FACTORYNAME = JR_lit("StoreFrontsHelperFactory");
}


