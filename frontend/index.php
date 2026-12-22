<?php
declare(strict_types=1);
require __DIR__ . '/config.php';

function h($v): string { return htmlspecialchars((string)($v ?? ''), ENT_QUOTES, 'UTF-8'); }

$notice = '';
$error = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    try {
        if (($_POST['action'] ?? '') === 'attendance') {
            $q = $pdo->prepare('INSERT INTO attendance (student_id, course_id, attendance_date, status) VALUES (?, ?, ?, ?)');
            $q->execute([(int)$_POST['student_id'], (int)$_POST['course_id'], $_POST['attendance_date'], $_POST['status']]);
            $notice = 'Attendance saved successfully.';
        } elseif (($_POST['action'] ?? '') === 'grade') {
            $q = $pdo->prepare('INSERT INTO grades (student_id, course_id, mid_sem_marks, assignment_marks, end_sem_marks) VALUES (?, ?, ?, ?, ?)');
            $q->execute([(int)$_POST['student_id'], (int)$_POST['course_id'], (float)$_POST['mid_sem_marks'], (float)$_POST['assignment_marks'], (float)$_POST['end_sem_marks']]);
            $notice = 'Marks saved. MySQL trigger calculated the grade automatically.';
        }
    } catch (PDOException $e) {
        $error = 'Save failed. Check duplicate student/course/date entries and mark limits. ' . $e->getMessage();
    }
}

$students = $pdo->query('SELECT student_id, enrollment_no, full_name FROM students ORDER BY full_name')->fetchAll();
$courses = $pdo->query('SELECT course_id, course_code, course_name FROM courses ORDER BY course_code')->fetchAll();
$studentCount = (int)$pdo->query('SELECT COUNT(*) FROM students')->fetchColumn();
$courseCount = (int)$pdo->query('SELECT COUNT(*) FROM courses')->fetchColumn();
$attendanceCount = (int)$pdo->query('SELECT COUNT(*) FROM attendance')->fetchColumn();
$defaulterCount = (int)$pdo->query('SELECT COUNT(*) FROM vw_low_attendance_alert')->fetchColumn();

$attendanceRows = $pdo->query('SELECT enrollment_no, full_name, course_code, total_classes, attended_classes, attendance_pct FROM vw_student_attendance_summary ORDER BY full_name, course_code')->fetchAll();
$defaulters = $pdo->query('SELECT enrollment_no, full_name, course_code, attendance_pct FROM vw_low_attendance_alert ORDER BY attendance_pct')->fetchAll();
$gradeRows = $pdo->query('SELECT enrollment_no, full_name, course_code, mid_sem_marks, assignment_marks, end_sem_marks, total_marks, letter_grade, grade_point FROM vw_student_grade_report ORDER BY full_name, course_code')->fetchAll();
$sgpaRows = $pdo->query("SELECT s.enrollment_no, s.full_name, ROUND(SUM(g.grade_point*c.credits)/NULLIF(SUM(c.credits),0),2) AS sgpa FROM grades g JOIN students s ON s.student_id=g.student_id JOIN courses c ON c.course_id=g.course_id GROUP BY s.student_id,s.enrollment_no,s.full_name ORDER BY sgpa DESC")->fetchAll();
?>
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>Digital Attendance &amp; Grading System</title><link rel="stylesheet" href="style.css">
</head>
<body>
<aside class="sidebar">
  <div class="brand"><span>DA</span><div><b>CampusDesk</b><small>Academic management</small></div></div>
  <p class="nav-title">WORKSPACE</p>
  <a class="active" href="#overview">▦ &nbsp; Overview</a><a href="#attendance">◷ &nbsp; Attendance</a><a href="#grades">▤ &nbsp; Grade reports</a><a href="#alerts">⚑ &nbsp; Low attendance</a>
  <div class="side-foot"><b>DBMS Minor Project</b><small>MySQL 8.0 · SQL Views · Triggers</small></div>
</aside>
<main class="main">
<header class="top"><div><small class="eyebrow">ACADEMIC MANAGEMENT</small><h1>Dashboard overview</h1><p>Attendance and academic performance at a glance.</p></div><span class="connected">● MySQL connected</span></header>
<?php if ($notice): ?><div class="message success"><?=h($notice)?></div><?php endif; ?>
<?php if ($error): ?><div class="message error"><?=h($error)?></div><?php endif; ?>

<section class="stats" id="overview">
 <article><label>Total students</label><strong><?=h($studentCount)?></strong><small>Registered records</small></article>
 <article><label>Total courses</label><strong><?=h($courseCount)?></strong><small>Available courses</small></article>
 <article><label>Attendance entries</label><strong><?=h($attendanceCount)?></strong><small>Saved records</small></article>
 <article><label>Below 75%</label><strong><?=h($defaulterCount)?></strong><small>Course-wise alerts</small></article>
</section>

<section class="forms">
 <article class="panel" id="attendance">
  <div class="panel-head"><div><small class="eyebrow">RECORD ENTRY</small><h2>Mark attendance</h2></div><span class="tag">New entry</span></div>
  <form method="post" class="form-grid"><input type="hidden" name="action" value="attendance">
   <label class="full">Student<select name="student_id" required><?php foreach($students as $s): ?><option value="<?=h($s['student_id'])?>"><?=h($s['full_name'])?> · <?=h($s['enrollment_no'])?></option><?php endforeach; ?></select></label>
   <label class="full">Course<select name="course_id" required><?php foreach($courses as $c): ?><option value="<?=h($c['course_id'])?>"><?=h($c['course_code'])?> · <?=h($c['course_name'])?></option><?php endforeach; ?></select></label>
   <label>Date<input type="date" name="attendance_date" value="<?=date('Y-m-d')?>" required></label>
   <label>Status<select name="status"><option>Present</option><option>Absent</option><option>Late</option></select></label>
   <button class="full" type="submit">Save attendance</button>
  </form>
 </article>
 <article class="panel" id="grades">
  <div class="panel-head"><div><small class="eyebrow">ACADEMIC RECORD</small><h2>Enter marks</h2></div><span class="tag">Auto grade</span></div>
  <form method="post" class="form-grid"><input type="hidden" name="action" value="grade">
   <label class="full">Student<select name="student_id" required><?php foreach($students as $s): ?><option value="<?=h($s['student_id'])?>"><?=h($s['full_name'])?> · <?=h($s['enrollment_no'])?></option><?php endforeach; ?></select></label>
   <label class="full">Course<select name="course_id" required><?php foreach($courses as $c): ?><option value="<?=h($c['course_id'])?>"><?=h($c['course_code'])?> · <?=h($c['course_name'])?></option><?php endforeach; ?></select></label>
   <label>Mid-sem <small>Max 20</small><input type="number" name="mid_sem_marks" min="0" max="20" step=".01" required></label>
   <label>Assignment <small>Max 10</small><input type="number" name="assignment_marks" min="0" max="10" step=".01" required></label>
   <label class="full">End-sem <small>Max 70</small><input type="number" name="end_sem_marks" min="0" max="70" step=".01" required></label>
   <button class="full" type="submit">Save marks &amp; calculate grade</button>
  </form>
  <p class="hint">Total marks, letter grade and grade point are calculated by the MySQL trigger.</p>
 </article>
</section>

<section class="panel table-panel">
 <div class="panel-head"><div><small class="eyebrow">DATABASE VIEW</small><h2>Attendance summary</h2></div><span class="tag">Course-wise</span></div>
 <div class="scroll"><table><thead><tr><th>Student</th><th>Enrollment no.</th><th>Course</th><th>Classes</th><th>Attended</th><th>Attendance</th></tr></thead><tbody>
 <?php foreach($attendanceRows as $r): ?><tr><td><?=h($r['full_name'])?></td><td><?=h($r['enrollment_no'])?></td><td><?=h($r['course_code'])?></td><td><?=h($r['total_classes'])?></td><td><?=h($r['attended_classes'])?></td><td><span class="percent <?=((float)$r['attendance_pct']<75?'low':'high')?>"><?=h($r['attendance_pct'])?>%</span></td></tr><?php endforeach; ?>
 <?php if(!$attendanceRows): ?><tr><td colspan="6" class="empty">No attendance records found.</td></tr><?php endif; ?>
 </tbody></table></div>
</section>

<section class="two-col" id="alerts">
 <article class="panel"><div class="panel-head"><div><small class="eyebrow">VW_LOW_ATTENDANCE_ALERT</small><h2>Below 75% attendance</h2></div><span class="tag warn">Alert</span></div>
 <div class="scroll"><table><thead><tr><th>Student</th><th>Course</th><th>Attendance</th></tr></thead><tbody>
 <?php foreach($defaulters as $r): ?><tr><td><?=h($r['full_name'])?><small class="sub"><?=h($r['enrollment_no'])?></small></td><td><?=h($r['course_code'])?></td><td><span class="percent low"><?=h($r['attendance_pct'])?>%</span></td></tr><?php endforeach; ?>
 <?php if(!$defaulters): ?><tr><td colspan="3" class="empty">No low-attendance records.</td></tr><?php endif; ?>
 </tbody></table></div></article>
 <article class="panel"><div class="panel-head"><div><small class="eyebrow">CREDIT-WEIGHTED CALCULATION</small><h2>Student SGPA</h2></div><span class="tag">Results</span></div>
 <div class="scroll"><table><thead><tr><th>Student</th><th>Enrollment no.</th><th>SGPA</th></tr></thead><tbody>
 <?php foreach($sgpaRows as $r): ?><tr><td><?=h($r['full_name'])?></td><td><?=h($r['enrollment_no'])?></td><td><b class="sgpa"><?=h($r['sgpa'])?></b></td></tr><?php endforeach; ?>
 <?php if(!$sgpaRows): ?><tr><td colspan="3" class="empty">No grade records found.</td></tr><?php endif; ?>
 </tbody></table></div></article>
</section>

<section class="panel table-panel">
 <div class="panel-head"><div><small class="eyebrow">VW_STUDENT_GRADE_REPORT</small><h2>Grade report</h2></div><span class="tag">Marks &amp; grades</span></div>
 <div class="scroll"><table><thead><tr><th>Student</th><th>Course</th><th>Mid / 20</th><th>Assignment / 10</th><th>End / 70</th><th>Total</th><th>Grade</th><th>Point</th></tr></thead><tbody>
 <?php foreach($gradeRows as $r): ?><tr><td><?=h($r['full_name'])?><small class="sub"><?=h($r['enrollment_no'])?></small></td><td><?=h($r['course_code'])?></td><td><?=h($r['mid_sem_marks'])?></td><td><?=h($r['assignment_marks'])?></td><td><?=h($r['end_sem_marks'])?></td><td><b><?=h($r['total_marks'])?></b></td><td><span class="grade"><?=h($r['letter_grade'])?></span></td><td><?=h($r['grade_point'])?></td></tr><?php endforeach; ?>
 <?php if(!$gradeRows): ?><tr><td colspan="8" class="empty">No grade records found.</td></tr><?php endif; ?>
 </tbody></table></div>
</section>
<footer>Digital Attendance and Grading System · DBMS Minor Project · MySQL 8.0</footer>
</main>
</body></html>
