// Generated Code Do Not Modify
// package org.platform
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "InputStream"

public class OpenGLResources : JObject
{
public:

   OpenGLResources jinit_OpenGLResources_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void init()
   {
   }
   virtual bool isExcluded(JString name)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual int getIdentifier(JString name, JString defType, JString defPackage)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual InputStream openRawResource(int id)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual InputStream openRawResourceFromName(JString resourceName)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual InputStream getResourceAsStream(JString resourceName)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JString getPackageName()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};

OpenGLResources OpenGLResources_instance;

void OpenGLResources_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OpenGLResources_instance = (OpenGLResources { }).jinit_OpenGLResources_0();
}

OpenGLResources OpenGLResources_getInstance()
{
        return (OpenGLResources_jclinit(), OpenGLResources_instance);
}


