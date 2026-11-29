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
import "LogUtil"
import "Group"
import "BasicArrayListD"
import "BasicArrayList"
import "CommonStrings"
import "GroupCommonFactory"
import "StringMaker"
import "StringUtil"

public class CompositeGroup : JObject
{
public:
   LogUtil logUtil;
   Group groupInterface;
   BasicArrayList list;

   void jfields_CompositeGroup()
   {
    this.logUtil = LogUtil_getInstance();
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   CompositeGroup jinit_CompositeGroup_1(Group groupInterface)
   {
      jinit_JObject_0();
      jfields_CompositeGroup();
      {
        this.groupInterface = groupInterface;
      }
      return this;
   }
   virtual void clear()
   {
        this.list.clear();
   }
   virtual void add(Group groupInterface)
   {
      StringUtil jtemp1;
        CommonStrings commonStrings;
        GroupCommonFactory groupCommonFactory;
        StringMaker stringBuffer;
        commonStrings = CommonStrings_getInstance();
        groupCommonFactory = GroupCommonFactory_getInstance();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(groupCommonFactory.ADDING_LABEL);
        stringBuffer.append(groupInterface.toString());
        stringBuffer.append(groupCommonFactory.TO_LABEL);
        jtemp1 = StringUtil_getInstance();
        stringBuffer.append(jtemp1.toString1(this.groupInterface));
        this.logUtil.putF(stringBuffer.toString(), this, commonStrings.ADD);
        this.list.add(groupInterface);
   }
   virtual bool isInGroup(Group groupInterface)
   {
        if (this.list.contains(groupInterface)) {
            return true;
        } else {
            return false;
        }
   }
   virtual Group getGroup()
   {
        return this.groupInterface;
   }
};


void CompositeGroup_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


