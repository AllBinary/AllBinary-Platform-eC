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
// package org.allbinary.input.automation.module.actions.script.condition.processors.output
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ProfileActionScriptOutputInterface"
import "DomSearchHelper"
import "ImageActionScriptOutputData"
import "ImageActionScriptOutput"
import "Node"

public class ProfileActionScriptOutputFactory : JObject
{
public:
   ProfileActionScriptOutputFactory jinit_ProfileActionScriptOutputFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void ProfileActionScriptOutputFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JObject ProfileActionScriptOutputFactory_getInstance1(Node node)
{
        JObject profileActionScriptOutputInterface;
        profileActionScriptOutputInterface = null;
        if (DomSearchHelper_getNodeNoThrow((ImageActionScriptOutputData_jclinit(), ImageActionScriptOutputData_NAME), node.getChildNodes()) != null) {
            profileActionScriptOutputInterface = (ImageActionScriptOutput { }).jinit_ImageActionScriptOutput_1(node);
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("No Such ActionScript Output")));
        }
        return profileActionScriptOutputInterface;
}


