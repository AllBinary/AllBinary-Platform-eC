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
// package org.allbinary.servlet
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AppUrlGlobals"
import "AbPathData"
import "URLGLOBALS"
import "WebappClassLoaderInfo"
import "HttpServletRequest"

public class BlisketServletUtil : JObject
{
public:

   BlisketServletUtil jinit_BlisketServletUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void init(HttpServletRequest request)
   {
      AbPathData jtemp2;
        AppUrlGlobals urlGlobals;
        urlGlobals = (AppUrlGlobals { }).jinit_AppUrlGlobals_0();
        jtemp2 = AbPathData_getInstance();
        
        urlGlobals.setWebappPath(request.getServletContext().getRealPath(jtemp2.SEPARATOR));
        URLGLOBALS_init(urlGlobals);
        
        WebappClassLoaderInfo_setLoader(this.getClass().getClassLoader());
   }
};

BlisketServletUtil BlisketServletUtil_instance;

void BlisketServletUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BlisketServletUtil_instance = (BlisketServletUtil { }).jinit_BlisketServletUtil_0();
}

BlisketServletUtil BlisketServletUtil_getInstance()
{
        return (BlisketServletUtil_jclinit(), BlisketServletUtil_instance);
}


