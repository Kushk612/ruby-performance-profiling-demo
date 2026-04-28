require 'bundler/setup'
Bundler.require

def memory_heavy_method
  arr = []
  10_000.times do
    arr << "user_#{rand(1000)}" * 10
  end
  arr
end

def cpu_heavy_method
  5000.times do
    'hello'.chars.sort.join
  end
end

def combined_method
  10.times do
    memory_heavy_method
    cpu_heavy_method
  end
end

# ================================
# MEMORY PROFILER
# ================================
def run_memory_profiler
  puts "\n=== MEMORY PROFILER ==="

  report = MemoryProfiler.report do
    combined_method
  end

  report.pretty_print(to_file: 'memory_report.txt')
  puts 'Memory report saved to memory_report.txt'
end

# ================================
# STACKPROF
# ================================
def run_stackprof
  puts "\n=== STACKPROF CPU ==="
  StackProf.run(mode: :cpu, out: 'tmp_cpu.dump') do
    combined_method
  end

  puts "\n=== STACKPROF WALL ==="
  StackProf.run(mode: :wall, out: 'tmp_wall.dump') do
    combined_method
  end

  puts "\n=== STACKPROF OBJECT ==="
  StackProf.run(mode: :object, out: 'tmp_object.dump') do
    combined_method
  end

  puts "\nStackProf dumps generated:"
  puts '- tmp_cpu.dump'
  puts '- tmp_wall.dump'
  puts '- tmp_object.dump'
end

# ================================
# RUN
# ================================
run_memory_profiler
run_stackprof

# to call into the console: stackprof tmp_wall.dump
