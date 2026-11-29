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
import "TransformHttpRequestDocument"
import "TransformDocumentInterface"
import "PageContext"
import "WeblisketSession"

public class TransformHttpRequestDocumentFactory : JObject
{
public:
   TransformHttpRequestDocumentFactory jinit_TransformHttpRequestDocumentFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void TransformHttpRequestDocumentFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JObject TransformHttpRequestDocumentFactory_getInstance2(PageContext pageContext, WeblisketSession weblisketSession)
{
        return ((JObject)((TransformHttpRequestDocument { }).jinit_TransformHttpRequestDocument_2(pageContext, weblisketSession)));
}


