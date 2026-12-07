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
import "MyFrame"
import "Dimension"
import "JTextField"
import "Frame"
import "JButton"
import "ActionListener"
import "ActionEvent"
import "GridLayout"
import "JLabel"
import "GraphicsException"
import "WorkAreaJPanel"
import "WorkAreaJPanelInterface"
import "WindowAdapter"
import "WindowEvent"

public class NewWorkAreaJDialog : JDialog
{
public:
   MyFrame parent;
   Dimension dimension;
   JTextField xSizeJTextField;
   JTextField ySizeJTextField;
   JTextField nameJTextField;
   NewWorkAreaJDialog jinit_NewWorkAreaJDialog_4(MyFrame parent, bool modal, Dimension dimension, JString newName)
   {
      {
        jinit_JDialog_2(((Frame)(parent)), modal);
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JButton submitButton;
            this.initComponents();
            this.parent = parent;
            this.xSizeJTextField = (JTextField { }).jinit_JTextField_1(JR_lit("12"));
            this.ySizeJTextField = (JTextField { }).jinit_JTextField_1(JR_lit("12"));
            this.nameJTextField = (JTextField { }).jinit_JTextField_1(newName);
            this.dimension = dimension;
            submitButton = (JButton { }).jinit_JButton_1(JR_lit("Ok"));
            submitButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
            this.setSize(150, 100);
            
            this.getContentPane().setLayout((GridLayout { }).jinit_GridLayout_2(5, 2));
            
            this.getContentPane().add((JLabel { }).jinit_JLabel_1(JR_lit("Please enter")));
            
            this.getContentPane().add((JLabel { }).jinit_JLabel_1(JR_lit(" the size.")));
            
            this.getContentPane().add((JLabel { }).jinit_JLabel_1(JR_lit("Name:")));
            
            this.getContentPane().add(this.nameJTextField);
            
            this.getContentPane().add((JLabel { }).jinit_JLabel_1(JR_lit("X: ")));
            
            this.getContentPane().add(this.xSizeJTextField);
            
            this.getContentPane().add((JLabel { }).jinit_JLabel_1(JR_lit("Y: ")));
            
            this.getContentPane().add(this.ySizeJTextField);
            
            this.getContentPane().add(submitButton);
            this.show();
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
      }
      return this;
   }
   void disposeNewDialog()
   {
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            Integer canvasWidth;
            Integer canvasHeight;
            JString newName;
            WorkAreaJPanel workAreaJPanel;
            canvasWidth = (Integer { }).jinit_Integer_1_String(this.xSizeJTextField.getText());
            canvasHeight = (Integer { }).jinit_Integer_1_String(this.ySizeJTextField.getText());
            newName = this.nameJTextField.getText();
            if (newName == null) {
                JR_throw((GraphicsException { }).jinit_GraphicsException_3_StringObjectString(JR_lit("No Name"), this, JR_lit("disposeNewDialog")));
            }
            workAreaJPanel = (WorkAreaJPanel { }).jinit_WorkAreaJPanel_4(newName, this.dimension, canvasWidth.intValue(), canvasHeight.intValue());
            workAreaJPanel.setLayout((GridLayout { }).jinit_GridLayout_2(1, 1));
            this.parent.add(((JObject)(workAreaJPanel)));
            this.dispose();
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            JR_throw(e);
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   void initComponents()
   {
        this.addWindowListener(null /* Java anonymous class of WindowAdapter: not converted */);
        this.pack();
   }
   void closeDialog(WindowEvent evt)
   {
        this.setVisible(false);
        this.dispose();
   }
};


void NewWorkAreaJDialog_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

void NewWorkAreaJDialog_main_(JString * args)
{
      NewWorkAreaJDialog jtemp11;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            jtemp11 = (NewWorkAreaJDialog { }).jinit_NewWorkAreaJDialog_4((MyFrame { }).jinit_MyFrame_0(), true, (Dimension { }).jinit_Dimension_2(100, 100), JR_lit("testing"));
            jtemp11.show();
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
}


