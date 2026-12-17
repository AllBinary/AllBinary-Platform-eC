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
// package org.allbinary.logic.util.cache
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "IndexedBasicArrayListCache"
import "LogUtil"
import "BasicArrayListUtil"
import "BasicArrayList"
import "StringMaker"

public class KeylessBasicArrayListCache : IndexedBasicArrayListCache
{
public:
   LogUtil logUtil;
   BasicArrayListUtil basicArrayListUtil;

   void jfields_KeylessBasicArrayListCache()
   {
    this.logUtil = LogUtil_getInstance();
    this.basicArrayListUtil = BasicArrayListUtil_getInstance();
   }
   KeylessBasicArrayListCache jinit_KeylessBasicArrayListCache_0()
   {
      jinit_IndexedBasicArrayListCache_0();
      jfields_KeylessBasicArrayListCache();
      {
      }
      return this;
   }
   virtual BasicArrayList get_()
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            BasicArrayList list;
            if (this.index >= this.list.size()) {
                this.addDefault();
            }
            
            list = ((BasicArrayList)(this.getAt(this.index++)));
            { BasicArrayList jreturnValue = list; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET, e);
            return this.basicArrayListUtil.getImmutableInstance();
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void clear()
   {
        BasicArrayList basicArrayList;
        IndexedBasicArrayListCache::clear();
        basicArrayList = null;
        { int index; for (index = this.list.size() - 1; index >= 0; index--) {
            basicArrayList = (((BasicArrayList)(this.list.objectArray[JR_index((void *)(this.list.objectArray), index)])));
            basicArrayList.clear();
        } }
   }
   virtual JString log()
   {
        StringMaker stringBuffer;
        JString S_LABEL;
        BasicArrayList basicArrayList;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("S: "));
        stringBuffer.appendint(this.list.size());
        S_LABEL = JR_lit(" s: ");
        basicArrayList = null;
        { int index; for (index = this.list.size() - 1; index >= 0; index--) {
            stringBuffer.append(S_LABEL);
            basicArrayList = (((BasicArrayList)(this.list.objectArray[JR_index((void *)(this.list.objectArray), index)])));
            stringBuffer.appendint(basicArrayList.size());
        } }
        return stringBuffer.toString();
   }
};


void KeylessBasicArrayListCache_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


