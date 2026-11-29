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
// package org.allbinary.game.input.mapping
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "StdUtil"
import "ABHashtable"
import "BasicArrayListD"
import "BasicArrayList"
import "InputToGameKeyMapping"
import "StringMaker"
import "StringUtil"
import "CommonLabels"
import "Input"

public class InputMapping : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   ABHashtable hashtable;
   BasicArrayList mappedList;

   void jfields_InputMapping()
   {
      StdUtil jtemp1;
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    jtemp1 = StdUtil_getInstance();
    this.hashtable = jtemp1.createHashtable();
    this.mappedList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   InputMapping jinit_InputMapping_0()
   {
      jinit_JObject_0();
      jfields_InputMapping();
      {
      }
      return this;
   }
   virtual int getTotalMapped()
   {
        return this.hashtable.size();
   }
   virtual bool isDefaultNew()
   {
        return false;
   }
   virtual InputToGameKeyMapping getDefault()
   {
        return InputToGameKeyMapping_getNullInstance();
   }
   virtual void removeAll()
   {
        this.hashtable.clear();
        this.mappedList.clear();
   }
   virtual void remove(Input input, Input mappedToInput)
   {
      CommonLabels jtemp2;
        StringMaker stringBuffer;
        StringUtil stringUtil;
        BasicArrayList list;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringUtil = StringUtil_getInstance();
        jtemp2 = CommonLabels_getInstance();
        stringBuffer.append(jtemp2.START_LABEL);
        stringBuffer.append(stringUtil.toString1(input));
        stringBuffer.append(JR_lit(" == "));
        stringBuffer.append(stringUtil.toString1(mappedToInput));
        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("InputMapping::remove"));
        list = this.getMappedInput(input);
        if (list.contains(mappedToInput)) {
            list.remove(mappedToInput);
            this.mappedList.remove(mappedToInput);
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append(JR_lit("Removed: "));
            stringBuffer.append(stringUtil.toString1(input));
            stringBuffer.append(JR_lit(" == "));
            stringBuffer.append(stringUtil.toString1(mappedToInput));
            this.logUtil.putF(stringBuffer.toString(), this, JR_lit("InputMapping::remove"));
        } else {
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append(JR_lit("Not Deleted: "));
            stringBuffer.append(stringUtil.toString1(input));
            stringBuffer.append(JR_lit(" == "));
            stringBuffer.append(stringUtil.toString1(mappedToInput));
            this.logUtil.putF(stringBuffer.toString(), this, JR_lit("InputMapping::remove"));
        }
   }
   virtual void addMapping(InputToGameKeyMapping inputToGameKeyMapping)
   {
        JR_throw((Exception { }).jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED));
   }
   virtual void add(Input input, Input mappedToInput)
   {
        BasicArrayList list;
        list = this.getMappedInput(input);
        if (!list.contains(mappedToInput)) {
            list.add(mappedToInput);
            this.mappedList.add(mappedToInput);
        }
   }
   virtual bool isMapped(Input input)
   {
        return this.mappedList.contains(input);
   }
   virtual BasicArrayList getMappedInput(Input id)
   {
        JObject mappingInputCanBeNullList;
        mappingInputCanBeNullList = this.hashtable.get_(id);
        if (mappingInputCanBeNullList == null) {
            BasicArrayList list;
            list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            this.hashtable.put_2_ObjectObject(id, list);
            return list;
        }
        return ((BasicArrayList)(mappingInputCanBeNullList));
   }
   virtual ABHashtable getHashtable()
   {
        return this.hashtable;
   }
};


void InputMapping_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


