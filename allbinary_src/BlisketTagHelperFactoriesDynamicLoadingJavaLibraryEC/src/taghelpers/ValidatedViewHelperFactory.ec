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
// package taghelpers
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

public class ValidatedViewHelperFactory : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TagHelperFactoryInterface") || JObject::jimplements(jname);
   }
   ValidatedViewHelperFactory jinit_ValidatedViewHelperFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual JObject getInstance2(HashMap hashMap, PageContext pageContext)
   {
        return HelperFactory_getInstance4((ValidatedViewHelperFactory_jclinit(), ValidatedViewHelperFactory_FACTORYNAME), (ValidatedViewHelperFactory_jclinit(), ValidatedViewHelperFactory_CLASSNAME), hashMap, pageContext);
   }
};

JString ValidatedViewHelperFactory_CLASSNAME;
JString ValidatedViewHelperFactory_FACTORYNAME;

void ValidatedViewHelperFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ValidatedViewHelperFactory_CLASSNAME = JR_lit("taghelpers.ValidationViewHelper");
   
   ValidatedViewHelperFactory_FACTORYNAME = JR_lit("taghelpers.ValidationViewHelperFactory");
}


