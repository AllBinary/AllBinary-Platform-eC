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
// package org.allbinary.game.identification
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GroupInterface"
import "StringUtil"
import "GroupCommonFactory"
import "StringMaker"

public class Group : JObject
{
public:
   JString name;
   short teamId;
   JString string;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GroupInterface") || JObject::jimplements(jname);
   }

   void jfields_Group()
   {
      StringUtil jtemp1;
      StringUtil jtemp2;
    jtemp1 = StringUtil_getInstance();
    this.name = jtemp1.EMPTY_STRING;
    jtemp2 = StringUtil_getInstance();
    this.string = jtemp2.EMPTY_STRING;
   }
   Group jinit_Group_2(JString teamName, short teamId)
   {
      jinit_JObject_0();
      jfields_Group();
      {
        this.teamId = teamId;
        this.setName(teamName);
      }
      return this;
   }
   virtual JString getGroupName()
   {
        return this.name;
   }
   virtual void setName(JString name)
   {
        GroupCommonFactory groupCommonFactory;
        StringMaker stringBuffer;
        this.name = name;
        groupCommonFactory = GroupCommonFactory_getInstance();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(groupCommonFactory.GROUP_NAME_LABEL);
        stringBuffer.append(this.name);
        stringBuffer.append(groupCommonFactory.ID_LABEL);
        stringBuffer.appendshort(this.teamId);
        this.string = stringBuffer.toString();
   }
   virtual short getGroupId()
   {
        return this.teamId;
   }
   virtual JString toString()
   {
        return this.string;
   }
};


void Group_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


