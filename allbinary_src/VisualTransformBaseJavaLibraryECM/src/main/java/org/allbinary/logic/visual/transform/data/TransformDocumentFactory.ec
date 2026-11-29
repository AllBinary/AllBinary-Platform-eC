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
// package org.allbinary.logic.visual.transform.data
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TransformDocument"
import "TransformDocumentInterface"

public class TransformDocumentFactory : JObject
{
public:
   TransformDocumentFactory jinit_TransformDocumentFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void TransformDocumentFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JObject TransformDocumentFactory_getInstance()
{
        return ((JObject)((TransformDocument { }).jinit_TransformDocument_0()));
}


