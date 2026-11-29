/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
import "CommonStrings"
import "HashMap"
import "PageContext"
import "LicensingException"

public class TagHelperFactory : JObject
{
public:
   CommonStrings commonStrings;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TagHelperFactoryInterface") || JObject::jimplements(jname);
   }

   void jfields_TagHelperFactory()
   {
    this.commonStrings = CommonStrings_getInstance();
   }

   TagHelperFactory jinit_TagHelperFactory_0()
   {
      jinit_JObject_0();
      jfields_TagHelperFactory();
      return this;
   }
   virtual JObject getInstance2(HashMap hashMap, PageContext pageContext)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};


void TagHelperFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


