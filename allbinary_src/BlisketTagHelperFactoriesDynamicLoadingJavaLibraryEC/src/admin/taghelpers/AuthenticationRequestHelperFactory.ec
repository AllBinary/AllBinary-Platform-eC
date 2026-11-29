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
import "HttpServletRequest"

public class AuthenticationRequestHelperFactory : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TagHelperFactoryInterface") || JObject::jimplements(jname);
   }
   AuthenticationRequestHelperFactory jinit_AuthenticationRequestHelperFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual JObject getInstance(HashMap hashMap, PageContext pageContext)
   {
        return HelperFactory_getInstance4((AuthenticationRequestHelperFactory_jclinit(), AuthenticationRequestHelperFactory_FACTORYNAME), (AuthenticationRequestHelperFactory_jclinit(), AuthenticationRequestHelperFactory_CLASSNAME), hashMap, pageContext);
   }
   virtual JObject getInstance_2_HashMapHttpServletRequest(HashMap hashMap, HttpServletRequest httpServletRequest)
   {
        return HelperFactory_getInstance4((AuthenticationRequestHelperFactory_jclinit(), AuthenticationRequestHelperFactory_FACTORYNAME), (AuthenticationRequestHelperFactory_jclinit(), AuthenticationRequestHelperFactory_CLASSNAME), hashMap, httpServletRequest);
   }
};

JString AuthenticationRequestHelperFactory_CLASSNAME;
JString AuthenticationRequestHelperFactory_FACTORYNAME;

void AuthenticationRequestHelperFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AuthenticationRequestHelperFactory_CLASSNAME = JR_lit("admin.taghelpers.AuthenticationRequestHelper");
   
   AuthenticationRequestHelperFactory_FACTORYNAME = JR_lit("AuthenticationRequestHelperFactory");
}


