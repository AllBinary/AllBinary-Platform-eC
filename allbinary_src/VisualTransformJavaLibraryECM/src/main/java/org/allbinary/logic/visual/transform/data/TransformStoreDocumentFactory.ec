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
import "TransformStoreDocument"
import "TransformDocumentInterface"
import "PageContext"
import "WeblisketSession"
import "SearchRequest"

public class TransformStoreDocumentFactory : JObject
{
public:
   TransformStoreDocumentFactory jinit_TransformStoreDocumentFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void TransformStoreDocumentFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JObject TransformStoreDocumentFactory_getInstance2(PageContext pageContext, WeblisketSession weblisketSession)
{
        return ((JObject)((TransformStoreDocument { }).jinit_TransformStoreDocument_2(pageContext, weblisketSession)));
}

JObject TransformStoreDocumentFactory_getInstance1(SearchRequest searchRequest)
{
        return ((JObject)((TransformStoreDocument { }).jinit_TransformStoreDocument_1(searchRequest)));
}


