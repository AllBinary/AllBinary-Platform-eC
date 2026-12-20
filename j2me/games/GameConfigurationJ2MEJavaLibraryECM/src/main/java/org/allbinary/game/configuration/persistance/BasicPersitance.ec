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
// package org.allbinary.game.configuration.persistance
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "PersistanceStrings"
import "PlatformRecordIdUtil"
import "BasicArrayListD"
import "BasicArrayList"
import "RecordStore"
import "AbeClientInformationInterface"
import "NullRecordStore"
import "PreLogUtil"
import "StringMaker"

public class BasicPersitance : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   PersistanceStrings persistanceStrings;
   PlatformRecordIdUtil platformRecordIdUtil;
   JString recordId;
   BasicArrayList valueList;
   BasicArrayList idList;

   void jfields_BasicPersitance()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.persistanceStrings = PersistanceStrings_getInstance();
    this.platformRecordIdUtil = PlatformRecordIdUtil_getInstance();
    this.valueList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.idList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   BasicPersitance jinit_BasicPersitance_1(JString recordId)
   {
      jinit_JObject_0();
      jfields_BasicPersitance();
      {
        this.recordId = recordId;
      }
      return this;
   }
   virtual void deleteRecoreStore(JObject abeClientInformation)
   {
        RecordStore_deleteRecordStore_1_String(this.getRecordId(abeClientInformation));
   }
   virtual void deleteAll(JObject abeClientInformation)
   {
        int size;
        size = this.idList.size();
        { int index; for (index = 0; index < size; index++) {
            Integer integer;
            integer = ((Integer)(this.idList.objectArray[JR_index((void *)(this.idList.objectArray), index)]));
            this.delete_(abeClientInformation, integer.intValue());
        } }
        this.clear();
   }
   virtual void delete_(JObject abeClientInformation, int deleteId)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
        RecordStore recordStore;
        recordStore = (NullRecordStore_jclinit(), NullRecordStore_NULL_RECORD_STORE);
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp3 = (StringMaker { }).jinit_StringMaker_0();
            jtemp2 = jtemp3.append(this.persistanceStrings.DELETING_WITH_ID);
            jtemp1 = jtemp2.appendint(deleteId);
            this.logUtil.putF(jtemp1.toString(), this, this.commonStrings.delete_);
            recordStore = RecordStore_openRecordStore_2_Stringboolean(this.getRecordId(abeClientInformation), true);
            recordStore.deleteRecord_1_int(deleteId);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (recordStore != null) {
                PreLogUtil_put(this.persistanceStrings.CLOSING_RECORDSTORE, this, this.commonStrings.delete_);
                recordStore.closeRecordStore_0();
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString getRecordId(JObject abeClientInformation)
   {
        return this.platformRecordIdUtil.getRecordId(abeClientInformation, this.recordId);
   }
   virtual BasicArrayList getList()
   {
        return this.valueList;
   }
   virtual BasicArrayList getIds()
   {
        return this.idList;
   }
   virtual void clear()
   {
        this.valueList.clear();
        this.idList.clear();
   }
};


void BasicPersitance_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


