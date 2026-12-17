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
// package org.allbinary.logic.system.security.crypt
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TsUtil"
import "AbCrypt"
import "KeySpecFactory"
import "CommonStrings"
import "PreLogUtil"
import "DatabaseEncoder"
import "StringUtil"

public class WeakCrypt : JObject
{
public:
   TsUtil tsUtil;
   AbCrypt abCrypt;

   void jfields_WeakCrypt()
   {
      KeySpecFactory jtemp1;
    this.tsUtil = TsUtil_getInstance();
    jtemp1 = KeySpecFactory_getInstance();
    this.abCrypt = (AbCrypt { }).jinit_AbCrypt_1(jtemp1.DES);
   }
   WeakCrypt jinit_WeakCrypt_1(int key)
   {
      jinit_JObject_0();
      jfields_WeakCrypt();
      {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.abCrypt.init((WeakCrypt_jclinit(), WeakCrypt_keys)[key]);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            PreLogUtil_putOE(commonStrings.EXCEPTION, this, JR_lit("SuperCrypt(key)"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
      }
      return this;
   }
   virtual JString encrypt(JString value)
   {
      StringUtil jtemp2;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            char * crypted;
            crypted = (void *)(this.abCrypt.encrypt((void *)(this.tsUtil.getByteArray(value))));
            { JString jreturnValue = DatabaseEncoder_encode((void *)(crypted)); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            PreLogUtil_putOE(JR_lit("Encrypt Failed"), this, JR_lit("encrypt"), e);
            jtemp2 = StringUtil_getInstance();
            return jtemp2.EMPTY_STRING;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JString decrypt(JString value)
   {
      StringUtil jtemp3;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            char * decrypted;
            decrypted = (void *)(this.abCrypt.decrypt((void *)(DatabaseEncoder_decode(value))));
            { JString jreturnValue = JString_fromBytes((void *)(decrypted), 0, JR_len((void *)(decrypted))); JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            PreLogUtil_putOE(JR_lit("decrypt Failed"), this, JR_lit("decrypt"), e);
            jtemp3 = StringUtil_getInstance();
            return jtemp3.EMPTY_STRING;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
};

JString * WeakCrypt_keys;
int WeakCrypt_KEYMAX;

void WeakCrypt_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   WeakCrypt_keys = ((JString *) JR_arrayOfRef(23, JR_lit("qwres6qewrupoi1132790jfahleavi89398"), JR_lit("143uk32lngf8675gt1tv9214uvt924ut9u9"), JR_lit("12kvjlvlkv11445v12951v512v9m51295v1"), JR_lit("gampipoiupg4g43y5u238tu2485u20u0932"), JR_lit("a93u5uu02s2d2g3259u4395u409u093u9vu"), JR_lit("nlkxzj90je3mln9l8l89qjf0j3v50j23r9j"), JR_lit("2lk5fn5j23nr8f0233vq35n23jn58vhy843"), JR_lit("9q24334m598t092tkn2iv0982456n425j9g"), JR_lit("5m9uvmt9436243m5v34g09d43i52ki35g99"), JR_lit("n123lr1iubiu2br32lv32rbu23b32ub2rlb"), JR_lit("va0u0iovji2ojpvj2oij22poiu4ov2uv28v"), JR_lit("bkk80gn2v9uc902340ut209pcup0u09utc9"), JR_lit("mn32m32neee23c42fn32nf3mf2n3fn2m3fm"), JR_lit("zcxpozo3423voizupovsijevnv3n33o33n3"), JR_lit("v0345324thv93h03893893vh893v8h3vhzz"), JR_lit("v8na898v8wyef9ty39yv98yaw39yeeyf8ye"), JR_lit("45zd36d34jg09434hfshp8uj9sy8s7cyr78"), JR_lit("b098yy0908vdvh983b2lb327980a76s5e5e"), JR_lit("v90y9v9p8y3r98pagsdgsagyr6y3985yhfh"), JR_lit("vblkzhhzp8yvzi8u4t9856456zy3rv8a388"), JR_lit("da7696023rgf28dssfa98asd879hg32hewe"), JR_lit("afo7d6ffkjb3jr3i34gb24ytuvu3jr3uryf"), JR_lit("4gijvqo8vq984hv984hj5j3511h832hf833")));
   
   WeakCrypt_KEYMAX = JR_len((WeakCrypt_jclinit(), WeakCrypt_keys));
}


