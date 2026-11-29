/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.identification
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NullUtil"
import "SmallIntegerSingletonFactory"

public class GroupCommonFactory : JObject
{
public:
   Integer ID;
   JString GROUP_NAME_LABEL;
   JString ID_LABEL;
   JString ADDING_LABEL;
   JString TO_LABEL;

   void jfields_GroupCommonFactory()
   {
      SmallIntegerSingletonFactory jtemp3;
    jtemp3 = SmallIntegerSingletonFactory_getInstance();
    this.ID = jtemp3.getAt(10);
    this.GROUP_NAME_LABEL = JR_lit("Group Name: ");
    this.ID_LABEL = JR_lit(" Id: ");
    this.ADDING_LABEL = JR_lit("Adding: ");
    this.TO_LABEL = JR_lit(" to: ");
   }

   GroupCommonFactory jinit_GroupCommonFactory_0()
   {
      jinit_JObject_0();
      jfields_GroupCommonFactory();
      return this;
   }
};

JObject GroupCommonFactory_instance;

void GroupCommonFactory_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   GroupCommonFactory_instance = jtemp1.NULL_OBJECT;
}

GroupCommonFactory GroupCommonFactory_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((GroupCommonFactory_jclinit(), GroupCommonFactory_instance) == jtemp2.NULL_OBJECT) {
            GroupCommonFactory_instance = (GroupCommonFactory { }).jinit_GroupCommonFactory_0();
        }
        return ((GroupCommonFactory)((GroupCommonFactory_jclinit(), GroupCommonFactory_instance)));
}


