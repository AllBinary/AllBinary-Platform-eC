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
// package org.allbinary.logic.visual.transform
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicTransformer"
import "ContextUriResolver"
import "BasicUriResolver"
import "URIResolver"
import "AbeClientInformationInterface"
import "TransformInfoInterface"

public class ContextTransformer : BasicTransformer
{
public:
   ContextTransformer jinit_ContextTransformer_2(JObject abeClientInformation, JObject transformInfoInterface)
   {
      {
        jinit_BasicTransformer_2(abeClientInformation, transformInfoInterface);
        this.setURIResolver(((URIResolver)((ContextUriResolver { }).jinit_ContextUriResolver_1(((BasicUriResolver)(this.getURIResolver()))))));
      }
      return this;
   }
};


void ContextTransformer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


