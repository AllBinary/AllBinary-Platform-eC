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
// package org.allbinary.game.ag.ai
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ThrustAIVisitor"

public class ThrustAIVisitorFactory : JObject
{
public:

   ThrustAIVisitorFactory jinit_ThrustAIVisitorFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
};

ThrustAIVisitor ThrustAIVisitorFactory_instance;

void ThrustAIVisitorFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ThrustAIVisitorFactory_instance = (ThrustAIVisitor { }).jinit_ThrustAIVisitor_0();
}

ThrustAIVisitor ThrustAIVisitorFactory_getInstance()
{
        return (ThrustAIVisitorFactory_jclinit(), ThrustAIVisitorFactory_instance);
}


