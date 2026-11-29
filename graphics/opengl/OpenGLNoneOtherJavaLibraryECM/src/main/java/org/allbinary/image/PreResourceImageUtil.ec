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
// package org.allbinary.image
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Image"
import "GL"
import "Graphics"

public class PreResourceImageUtil : JObject
{
public:

   PreResourceImageUtil jinit_PreResourceImageUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual Image encapsulate(Image image)
   {
        return image;
   }
   virtual void updateGL(JObject gl, Image image)
   {
   }
   virtual void update(Graphics graphics, Image image)
   {
   }
};

PreResourceImageUtil PreResourceImageUtil_instance;

void PreResourceImageUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PreResourceImageUtil_instance = (PreResourceImageUtil { }).jinit_PreResourceImageUtil_0();
}

PreResourceImageUtil PreResourceImageUtil_getInstance()
{
        return (PreResourceImageUtil_jclinit(), PreResourceImageUtil_instance);
}


