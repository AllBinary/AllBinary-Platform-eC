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
// package org.allbinary.graphics.j2me.dialog
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "JDialog"
import "LogUtil"
import "StdUtil"
import "HashMap"
import "Frame"
import "JTextField"
import "JLabel"
import "JPanel"
import "JButton"
import "WindowConstants"
import "ActionListener"
import "ActionEvent"
import "GroupLayout"
import "LayoutStyle"
import "HashMapJDialogListenerInterface"
import "CommonStrings"
import "EventQueue"
import "ARunnable"
import "JFrame"
import "WindowAdapter"
import "WindowEvent"

public class RotateJDialog : JDialog
{
public:
   LogUtil logUtil;
   HashMap hashMap;
   JTextField angleIncrementJTextField;
   JButton jButton1;
   JLabel jLabel1;
   JLabel jLabel2;
   JPanel jPanel1;
   JTextField totalRotationJTextField;

   void jfields_RotateJDialog()
   {
      StdUtil jtemp1;
    this.logUtil = LogUtil_getInstance();
    jtemp1 = StdUtil_getInstance();
    this.hashMap = jtemp1.createHashMap();
   }
   RotateJDialog jinit_RotateJDialog_2(Frame parent, bool modal)
   {
      {
        jinit_JDialog_2(parent, modal);
        jfields_RotateJDialog();
        this.initComponents();
      }
      return this;
   }
   void initComponents()
   {
        GroupLayout jPanel1Layout;
        GroupLayout layout;
        this.angleIncrementJTextField = (JTextField { }).jinit_JTextField_0();
        this.jLabel1 = (JLabel { }).jinit_JLabel_0();
        this.totalRotationJTextField = (JTextField { }).jinit_JTextField_0();
        this.jLabel2 = (JLabel { }).jinit_JLabel_0();
        this.jPanel1 = (JPanel { }).jinit_JPanel_0();
        this.jButton1 = (JButton { }).jinit_JButton_0();
        this.setDefaultCloseOperation(WindowConstants_DISPOSE_ON_CLOSE);
        this.angleIncrementJTextField.setText(JR_lit("36"));
        this.jLabel1.setText(JR_lit("Angle Increment:"));
        this.totalRotationJTextField.setText(JR_lit("360"));
        this.jLabel2.setText(JR_lit("Total Angular Rotation:"));
        this.jButton1.setText(JR_lit("OK"));
        this.jButton1.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        jPanel1Layout = (GroupLayout { }).jinit_GroupLayout_1(this.jPanel1);
        this.jPanel1.setLayout(jPanel1Layout);
        
        
        
        
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(jPanel1Layout.createSequentialGroup().addGap(62, 62, 62).addComponent(this.jButton1).addContainerGap(62, (Short_jclinit(), Short_MAX_VALUE))));
        
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(GroupLayout_Alignment.LEADING).addComponent(this.jButton1));
        layout = (GroupLayout { }).jinit_GroupLayout_1(this.getContentPane());
        
        this.getContentPane().setLayout(layout);
        
        
        
        
        
        
        
        
        
        
        
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addGroup(layout.createParallelGroup(GroupLayout_Alignment.TRAILING).addComponent(this.jLabel1).addComponent(this.jLabel2)).addPreferredGap(LayoutStyle_ComponentPlacement.UNRELATED).addGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addComponent(this.totalRotationJTextField, GroupLayout_Alignment.TRAILING, GroupLayout_DEFAULT_SIZE, 31, (Short_jclinit(), Short_MAX_VALUE)).addComponent(this.angleIncrementJTextField, GroupLayout_Alignment.TRAILING, GroupLayout_PREFERRED_SIZE, 31, GroupLayout_PREFERRED_SIZE)).addContainerGap()).addComponent(this.jPanel1, GroupLayout_Alignment.TRAILING, GroupLayout_DEFAULT_SIZE, GroupLayout_DEFAULT_SIZE, (Short_jclinit(), Short_MAX_VALUE)));
        
        
        
        
        
        
        
        
        
        
        
        
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addGroup(layout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.angleIncrementJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE).addComponent(this.jLabel1)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.totalRotationJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE).addComponent(this.jLabel2)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED, 16, (Short_jclinit(), Short_MAX_VALUE)).addComponent(this.jPanel1, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE).addContainerGap()));
        this.pack();
   }
   void jButton1ActionPerformed(ActionEvent evt)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.hashMap.put(Integer_valueOf_1(0), Integer_valueOfString(this.angleIncrementJTextField.getText()));
            this.hashMap.put(Integer_valueOf_1(1), Integer_valueOfString(this.totalRotationJTextField.getText()));
            ((void (*)(void *, void *))JR_method((((JObject)(this.getParent()))), "onHashMap"))((((JObject)(this.getParent()))), this.hashMap);
            this.setVisible(false);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.putF(commonStrings.EXCEPTION, this, JR_lit("jButton1ActionPerformed"));
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void RotateJDialog_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

void RotateJDialog_main_(JString * args)
{
        EventQueue_invokeLater(null /* Java anonymous class of ARunnable: not converted */);
}


